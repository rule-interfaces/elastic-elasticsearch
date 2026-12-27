public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslFieldAndFormat: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslFieldAndFormat.Full)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslFieldAndFormat {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["field"]) { return .full(try Elastic.Elasticsearch.QueryDslFieldAndFormat.Full.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslFieldAndFormat.Full.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslFieldAndFormat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var format: String?
        public var includeUnmapped: Bool?

        public init(field: String, format: String? = nil, includeUnmapped: Bool? = nil) {
            self.field = field
            self.format = format
            self.includeUnmapped = includeUnmapped
        }
    }
}
