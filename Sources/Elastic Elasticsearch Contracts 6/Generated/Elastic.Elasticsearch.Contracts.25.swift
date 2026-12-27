public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6.QueryRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rule: Rule.Interface, Sendable {
        public protocol Interface {
            func get(rulesetId: String, ruleId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.QueryRulesQueryRule
            func replace(
                rulesetId: String,
                ruleId: String,
                _ request: ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.QueryRules.Rule.Reply.Replace
            func delete(rulesetId: String, ruleId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule: HTTP.Interface {}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query_rules"
        \.rulesetId
        "_rule"
        \.ruleId
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_query_rules"
        \.rulesetId
        "_rule"
        \.ruleId
        HTTP.Body.json(ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_query_rules"
        \.rulesetId
        "_rule"
        \.ruleId
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var type: ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.TypeValue
        public var criteria: ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.Criteria
        public var actions: Elastic.Elasticsearch.QueryRulesQueryRuleActions
        public var priority: Int64?

        public init(
            type: ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.TypeValue,
            criteria: ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.Criteria,
            actions: Elastic.Elasticsearch.QueryRulesQueryRuleActions,
            priority: Int64? = nil
        ) {
            self.type = type
            self.criteria = criteria
            self.actions = actions
            self.priority = priority
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts6.QueryRules.Rule.Reply.Replace.Result

        public init(result: ElasticElasticsearchContracts6.QueryRules.Rule.Reply.Replace.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.TypeValue {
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

extension ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.Criteria {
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

extension ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pinned
        case exclude
        case other(String)
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace {
    public enum Criteria: Hashable, Sendable, JSON.Coded {
        indirect case queryRulesQueryRuleCriteria(Elastic.Elasticsearch.QueryRulesQueryRuleCriteria)
        indirect case list([Elastic.Elasticsearch.QueryRulesQueryRuleCriteria])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Reply.Replace.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "deleted": .deleted
            case "not_found": .notFound
            case "noop": .noop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .deleted: "deleted"
        case .notFound: "not_found"
        case .noop: "noop"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Rule.Reply.Replace {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
