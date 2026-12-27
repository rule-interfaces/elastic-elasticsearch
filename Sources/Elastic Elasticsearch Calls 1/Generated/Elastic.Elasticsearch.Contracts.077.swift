import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Cluster.Stats {
    public struct Node: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.Cluster.Stats {
    public func node(_ nodeId: String) -> Elastic.Elasticsearch.Path.Cluster.Stats.Node { .init(contract: contract, nodeId: nodeId) }
}

extension Elastic.Elasticsearch.Path.Cluster.Stats.Node {
    public func get(includeRemotes: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ClusterStatsStatsResponseBase {
        try await self.contract.cluster.stats.nodes.get(nodeId: self.nodeId, ElasticElasticsearchContracts1.Cluster.Stats.Nodes.Request.GetQuery(includeRemotes: includeRemotes, timeout: timeout))
    }
}
