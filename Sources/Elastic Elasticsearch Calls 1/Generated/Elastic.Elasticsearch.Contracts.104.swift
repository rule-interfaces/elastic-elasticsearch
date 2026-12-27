public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Enrich {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Enrich {
    public var stats: Elastic.Elasticsearch.Path.Enrich.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Enrich.Stats {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Enrich.Stats.Reply.Get {
        try await self.contract.enrich.stats.get(ElasticElasticsearchContracts2.Enrich.Stats.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
