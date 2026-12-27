public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Rule: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let setId: String
        package let ruleId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func rule(_ setId: String, _ ruleId: String) -> Elastic.Elasticsearch.Path.Rule { .init(contract: contract, setId: setId, ruleId: ruleId) }
}

extension Elastic.Elasticsearch.Path.Rule {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SynonymsSynonymRuleRead { try await self.contract.synonyms.get(setId: self.setId, ruleId: self.ruleId) }

    public func replace(
        _ query: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceSetIdQuery,
        _ request: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceSetId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SynonymsSynonymsUpdateResult {
        try await self.contract.synonyms.replace(setId: self.setId, ruleId: self.ruleId, query, request)
    }

    public func delete(refresh: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SynonymsSynonymsUpdateResult {
        try await self.contract.synonyms.delete(setId: self.setId, ruleId: self.ruleId, ElasticElasticsearchContracts7.Synonyms.Request.DeleteSetIdQuery(refresh: refresh))
    }
}
