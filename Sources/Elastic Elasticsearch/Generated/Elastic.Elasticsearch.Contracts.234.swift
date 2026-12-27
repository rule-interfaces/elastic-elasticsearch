public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path {
    public struct Ruleset: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let rulesetId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func ruleset(_ rulesetId: String) -> Elastic.Elasticsearch.Path.Ruleset { .init(contract: contract, rulesetId: rulesetId) }
}

extension Elastic.Elasticsearch.Path.Ruleset {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.QueryRulesQueryRuleset { try await self.contract.queryRules.get(rulesetId: self.rulesetId) }

    public func replace(rules: ElasticElasticsearchContracts6.QueryRules.Request.Replace.Rules) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.QueryRules.Reply.Replace {
        try await self.contract.queryRules.replace(rulesetId: self.rulesetId, ElasticElasticsearchContracts6.QueryRules.Request.Replace(rules: rules))
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.queryRules.delete(rulesetId: self.rulesetId) }

    public func test(matchCriteria: [String: JSON]) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.QueryRules.Reply.Test {
        try await self.contract.queryRules.test(rulesetId: self.rulesetId, ElasticElasticsearchContracts6.QueryRules.Request.Test(matchCriteria: matchCriteria))
    }
}
