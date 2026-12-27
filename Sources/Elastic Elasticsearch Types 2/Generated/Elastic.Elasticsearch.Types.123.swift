import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum QueryDslPrefixQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.QueryDslPrefixQuery.Full)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslPrefixQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["value"]) { return .full(try Elastic.Elasticsearch.QueryDslPrefixQuery.Full.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.QueryDslPrefixQuery.Full.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslPrefixQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var rewrite: String?
        public var caseInsensitive: Bool?

        public init(value: String, boost: Double? = nil, name: String? = nil, rewrite: String? = nil, caseInsensitive: Bool? = nil) {
            self.value = value
            self.boost = boost
            self.name = name
            self.rewrite = rewrite
            self.caseInsensitive = caseInsensitive
        }
    }
}
