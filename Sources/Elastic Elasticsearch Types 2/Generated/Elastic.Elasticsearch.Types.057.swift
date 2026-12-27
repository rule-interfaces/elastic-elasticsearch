public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRulesListRulesetsQueryRulesetListItem: Hashable, Sendable, JSON.Coded {
        public var rulesetId: String
        public var ruleTotalCount: Int64
        public var ruleCriteriaTypesCounts: [String: Int64]
        public var ruleTypeCounts: [String: Int64]

        public init(rulesetId: String, ruleTotalCount: Int64, ruleCriteriaTypesCounts: [String: Int64], ruleTypeCounts: [String: Int64]) {
            self.rulesetId = rulesetId
            self.ruleTotalCount = ruleTotalCount
            self.ruleCriteriaTypesCounts = ruleCriteriaTypesCounts
            self.ruleTypeCounts = ruleTypeCounts
        }
    }
}
