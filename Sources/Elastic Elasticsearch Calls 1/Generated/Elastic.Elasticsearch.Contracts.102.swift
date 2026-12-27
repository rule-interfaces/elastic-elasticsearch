public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Enrich.Policy {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Enrich.Policy {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Enrich.Policy.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Enrich.Policy.Item {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Enrich.Policy.Reply.GetName {
        try await self.contract.enrich.policy.get(name: self.name, ElasticElasticsearchContracts2.Enrich.Policy.Request.GetNameQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        _ query: ElasticElasticsearchContracts2.Enrich.Policy.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts2.Enrich.Policy.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.enrich.policy.replace(name: self.name, query, request)
    }

    public func delete(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.enrich.policy.delete(name: self.name, ElasticElasticsearchContracts2.Enrich.Policy.Request.DeleteQuery(masterTimeout: masterTimeout))
    }
}
