public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5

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
        masterTimeout: String? = nil,
        geoMatch: Elastic.Elasticsearch.EnrichPolicy? = nil,
        match: Elastic.Elasticsearch.EnrichPolicy? = nil,
        range: Elastic.Elasticsearch.EnrichPolicy? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.enrich.policy.replace(
            name: self.name,
            ElasticElasticsearchContracts2.Enrich.Policy.Request.ReplaceQuery(masterTimeout: masterTimeout),
            ElasticElasticsearchContracts2.Enrich.Policy.Request.Replace(geoMatch: geoMatch, match: match, range: range)
        )
    }

    public func delete(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.enrich.policy.delete(name: self.name, ElasticElasticsearchContracts2.Enrich.Policy.Request.DeleteQuery(masterTimeout: masterTimeout))
    }
}
