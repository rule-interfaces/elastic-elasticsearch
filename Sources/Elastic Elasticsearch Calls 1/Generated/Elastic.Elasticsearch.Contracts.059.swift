public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ccr {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ccr {
    public var stats: Elastic.Elasticsearch.Path.Ccr.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ccr.Stats {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Stats.Reply.GetQuery {
        try await self.contract.ccr.stats.get(ElasticElasticsearchContracts1.Ccr.Stats.Request.GetQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
