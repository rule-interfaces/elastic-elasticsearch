public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Slm {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Slm {
    public var stats: Elastic.Elasticsearch.Path.Slm.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Slm.Stats {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Slm.Stats.Reply.Get {
        try await self.contract.slm.stats.get(ElasticElasticsearchContracts7.Slm.Stats.Request.GetQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
