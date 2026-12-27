public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Enrich {
    public struct Policy: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Enrich {
    public var policy: Elastic.Elasticsearch.Path.Enrich.Policy { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Enrich.Policy {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Enrich.Policy.Reply.GetQuery {
        try await self.contract.enrich.policy.get(ElasticElasticsearchContracts2.Enrich.Policy.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
