public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRulesQueryRule: Hashable, Sendable, JSON.Coded {
        public var ruleId: String
        public var type: Elastic.Elasticsearch.QueryRulesQueryRule.TypeValue
        public var criteria: Elastic.Elasticsearch.QueryRulesQueryRule.Criteria
        public var actions: Elastic.Elasticsearch.QueryRulesQueryRuleActions
        public var priority: Int64?

        public init(
            ruleId: String,
            type: Elastic.Elasticsearch.QueryRulesQueryRule.TypeValue,
            criteria: Elastic.Elasticsearch.QueryRulesQueryRule.Criteria,
            actions: Elastic.Elasticsearch.QueryRulesQueryRuleActions,
            priority: Int64? = nil
        ) {
            self.ruleId = ruleId
            self.type = type
            self.criteria = criteria
            self.actions = actions
            self.priority = priority
        }
    }
}

extension Elastic.Elasticsearch.QueryRulesQueryRule.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pinned": .pinned
            case "exclude": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pinned: "pinned"
        case .exclude: "exclude"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryRulesQueryRule.Criteria {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["type"]) { return .queryRulesQueryRuleCriteria(try Elastic.Elasticsearch.QueryRulesQueryRuleCriteria.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryRulesQueryRuleCriteria.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryRulesQueryRuleCriteria(let value): try Elastic.Elasticsearch.QueryRulesQueryRuleCriteria.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryRulesQueryRuleCriteria.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryRulesQueryRule {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pinned
        case exclude
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryRulesQueryRule {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case queryRulesQueryRuleCriteria(Elastic.Elasticsearch.QueryRulesQueryRuleCriteria)
        indirect case list([Elastic.Elasticsearch.QueryRulesQueryRuleCriteria])
        case other(JSON)
    }
}
