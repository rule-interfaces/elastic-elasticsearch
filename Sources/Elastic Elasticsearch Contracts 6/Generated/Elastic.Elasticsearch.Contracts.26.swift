public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct QueryRules: QueryRules.Interface, Sendable {
        public protocol Interface {
            var rule: ElasticElasticsearchContracts6.QueryRules.Rule { get }
            func get(rulesetId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.QueryRulesQueryRuleset
            func replace(
                rulesetId: String,
                _ request: ElasticElasticsearchContracts6.QueryRules.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.QueryRules.Reply.Replace
            func delete(rulesetId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts6.QueryRules.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.QueryRules.Reply.GetQuery
            func test(
                rulesetId: String,
                _ request: ElasticElasticsearchContracts6.QueryRules.Request.Test
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.QueryRules.Reply.Test
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules: HTTP.Interface {}

extension ElasticElasticsearchContracts6.QueryRules.GetRulesetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query_rules"
        \.rulesetId
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_query_rules"
        \.rulesetId
        HTTP.Body.json(ElasticElasticsearchContracts6.QueryRules.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_query_rules"
        \.rulesetId
    }
}

extension ElasticElasticsearchContracts6.QueryRules.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query_rules"
        HTTP.Query.form(ElasticElasticsearchContracts6.QueryRules.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_query_rules"
        \.rulesetId
        "_test"
        HTTP.Body.json(ElasticElasticsearchContracts6.QueryRules.Request.Test.self)
    }
}

extension ElasticElasticsearchContracts6.QueryRules {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.QueryRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var rules: ElasticElasticsearchContracts6.QueryRules.Request.Replace.Rules

        public init(rules: ElasticElasticsearchContracts6.QueryRules.Request.Replace.Rules) {
            self.rules = rules
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?

        public init(from: Int64? = nil, size: Int64? = nil) {
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var matchCriteria: [String: JSON]

        public init(matchCriteria: [String: JSON]) {
            self.matchCriteria = matchCriteria
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.QueryRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var result: ElasticElasticsearchContracts6.QueryRules.Reply.Replace.Result

        public init(result: ElasticElasticsearchContracts6.QueryRules.Reply.Replace.Result) {
            self.result = result
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Elastic.Elasticsearch.QueryRulesListRulesetsQueryRulesetListItem]

        public init(count: Int64, results: [Elastic.Elasticsearch.QueryRulesListRulesetsQueryRulesetListItem]) {
            self.count = count
            self.results = results
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var totalMatchedRules: Int64
        public var matchedRules: [Elastic.Elasticsearch.QueryRulesTestQueryRulesetMatchedRule]

        public init(totalMatchedRules: Int64, matchedRules: [Elastic.Elasticsearch.QueryRulesTestQueryRulesetMatchedRule]) {
            self.totalMatchedRules = totalMatchedRules
            self.matchedRules = matchedRules
        }
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Request.Replace.Rules {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["rule_id", "type", "criteria", "actions"]) {
                    return .queryRulesQueryRule(try Elastic.Elasticsearch.QueryRulesQueryRule.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryRulesQueryRule.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryRulesQueryRule(let value): try Elastic.Elasticsearch.QueryRulesQueryRule.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryRulesQueryRule.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Request.Replace {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case queryRulesQueryRule(Elastic.Elasticsearch.QueryRulesQueryRule)
        indirect case list([Elastic.Elasticsearch.QueryRulesQueryRule])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts6.QueryRules.Reply.Replace.Result {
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

extension ElasticElasticsearchContracts6.QueryRules.Reply.Replace {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
