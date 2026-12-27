import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Cluster {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public var stats: Elastic.Elasticsearch.Path.Cluster.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster.Stats {
    public func get(includeRemotes: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ClusterStatsStatsResponseBase {
        try await self.contract.cluster.stats.get(ElasticElasticsearchContracts1.Cluster.Stats.Request.GetQuery(includeRemotes: includeRemotes, timeout: timeout))
    }
}
