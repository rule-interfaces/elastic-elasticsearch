public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Memory {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.Memory {
    public var stats: Elastic.Elasticsearch.Path.Ml.Memory.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.Memory.Stats {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Memory.Stats.Reply.GetQuery {
        try await self.contract.ml.memory.stats.get(ElasticElasticsearchContracts5.Ml.Memory.Stats.Request.GetQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
