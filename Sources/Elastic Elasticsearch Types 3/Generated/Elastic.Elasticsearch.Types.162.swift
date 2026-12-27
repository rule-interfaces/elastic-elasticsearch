import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslWeightedTokensQuery: Hashable, Sendable, JSON.Coded {
        public var tokens: Elastic.Elasticsearch.QueryDslWeightedTokensQuery.Tokens
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var pruningConfig: Elastic.Elasticsearch.TokenPruningConfig?

        public init(tokens: Elastic.Elasticsearch.QueryDslWeightedTokensQuery.Tokens, boost: Double? = nil, name: String? = nil, pruningConfig: Elastic.Elasticsearch.TokenPruningConfig? = nil) {
            self.tokens = tokens
            self.boost = boost
            self.name = name
            self.pruningConfig = pruningConfig
        }
    }
}

extension Elastic.Elasticsearch.QueryDslWeightedTokensQuery.Tokens {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Double.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.Dictionary(Double.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Double.coder).json(value)
                case .list(let value): try JSON.Array(JSON.Dictionary(Double.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslWeightedTokensQuery {
    public enum Tokens: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Double])
        indirect case list([[String: Double]])
        case other(JSON)
    }
}
