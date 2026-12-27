public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Ruleset {
    public struct RuleStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let rulesetId: String
        package let ruleId: String
    }
}

extension Elastic.Elasticsearch.Path.Ruleset {
    public func rule(_ ruleId: String) -> Elastic.Elasticsearch.Path.Ruleset.RuleStep { .init(contract: contract, rulesetId: rulesetId, ruleId: ruleId) }
}

extension Elastic.Elasticsearch.Path.Ruleset.RuleStep {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.QueryRulesQueryRule {
        try await self.contract.queryRules.rule.get(rulesetId: self.rulesetId, ruleId: self.ruleId)
    }

    public func replace(
        type: ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.TypeValue,
        criteria: ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace.Criteria,
        actions: Elastic.Elasticsearch.QueryRulesQueryRuleActions,
        priority: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.QueryRules.Rule.Reply.Replace {
        try await self.contract.queryRules.rule.replace(
            rulesetId: self.rulesetId,
            ruleId: self.ruleId,
            ElasticElasticsearchContracts6.QueryRules.Rule.Request.Replace(type: type, criteria: criteria, actions: actions, priority: priority)
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.queryRules.rule.delete(rulesetId: self.rulesetId, ruleId: self.ruleId)
    }
}
