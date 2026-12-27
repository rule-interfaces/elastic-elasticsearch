public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum Script: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.Script.Full)
        indirect case any(Elastic.Elasticsearch.ScriptSource)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.Script {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .full(try Elastic.Elasticsearch.Script.Full.coder.parse(json: json)) }
                if json.isString || json.isObject { return .any(try Elastic.Elasticsearch.ScriptSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.Script.Full.coder.json(value)
                case .any(let value): try Elastic.Elasticsearch.ScriptSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var source: Elastic.Elasticsearch.ScriptSource?
        public var id: String?
        public var params: [String: JSON]?
        public var lang: Elastic.Elasticsearch.ScriptLanguage?
        public var options: [String: String]?

        public init(
            source: Elastic.Elasticsearch.ScriptSource? = nil,
            id: String? = nil,
            params: [String: JSON]? = nil,
            lang: Elastic.Elasticsearch.ScriptLanguage? = nil,
            options: [String: String]? = nil
        ) {
            self.source = source
            self.id = id
            self.params = params
            self.lang = lang
            self.options = options
        }
    }
}
