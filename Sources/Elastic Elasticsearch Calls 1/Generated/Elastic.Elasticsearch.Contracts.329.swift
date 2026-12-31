import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Nodes {
    public struct ItemStep2: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes {
    public func callAsFunction(_ nodeId: String, _ metric: String) -> Elastic.Elasticsearch.Path.Nodes.ItemStep2 { .init(contract: contract, nodeId: nodeId, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Nodes.ItemStep2 {
    public func get(flatSettings: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesInfoResponseBase {
        try await self.contract.nodes.get(nodeId: self.nodeId, metric: self.metric, ElasticElasticsearchContracts6.Nodes.Request.GetNodeIdMetricQuery(flatSettings: flatSettings, timeout: timeout))
    }
}
