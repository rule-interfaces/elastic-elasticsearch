public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRulesTestQueryRulesetMatchedRule: Hashable, Sendable, JSON.Coded {
        public var rulesetId: String
        public var ruleId: String

        public init(rulesetId: String, ruleId: String) {
            self.rulesetId = rulesetId
            self.ruleId = ruleId
        }
    }
}
