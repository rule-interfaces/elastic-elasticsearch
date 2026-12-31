public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum ScriptTransform: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.ScriptTransform.Full)
        indirect case any(Elastic.Elasticsearch.ScriptSource)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ScriptTransform {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .full(try Elastic.Elasticsearch.ScriptTransform.Full.coder.parse(json: json)) }
                if json.isString || json.isObject { return .any(try Elastic.Elasticsearch.ScriptSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.ScriptTransform.Full.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.ScriptSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ScriptTransform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var lang: String?
        public var params: [String: JSON]?
        public var source: Elastic.Elasticsearch.ScriptSource?
        public var id: String?

        public init(lang: String? = nil, params: [String: JSON]? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil, id: String? = nil) {
            self.lang = lang
            self.params = params
            self.source = source
            self.id = id
        }
    }
}
