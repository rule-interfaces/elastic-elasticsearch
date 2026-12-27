public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRulesQueryRuleset: Hashable, Sendable, JSON.Coded {
        public var rulesetId: String
        public var rules: [Elastic.Elasticsearch.QueryRulesQueryRule]

        public init(rulesetId: String, rules: [Elastic.Elasticsearch.QueryRulesQueryRule]) {
            self.rulesetId = rulesetId
            self.rules = rules
        }
    }
}
