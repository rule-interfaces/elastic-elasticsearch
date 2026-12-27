import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslRuleQuery: Hashable, Sendable, JSON.Coded {
        public var organic: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var matchCriteria: JSON
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var rulesetIds: Elastic.Elasticsearch.QueryDslRuleQuery.RulesetIds?
        public var rulesetId: String?

        public init(
            organic: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            matchCriteria: JSON,
            boost: Double? = nil,
            name: String? = nil,
            rulesetIds: Elastic.Elasticsearch.QueryDslRuleQuery.RulesetIds? = nil,
            rulesetId: String? = nil
        ) {
            self.organic = organic
            self.matchCriteria = matchCriteria
            self.boost = boost
            self.name = name
            self.rulesetIds = rulesetIds
            self.rulesetId = rulesetId
        }
    }
}

extension Elastic.Elasticsearch.QueryDslRuleQuery.RulesetIds {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslRuleQuery {
    public enum RulesetIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
