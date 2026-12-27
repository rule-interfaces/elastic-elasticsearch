import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Nodes.Item.Usage {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.Usage {
    public func callAsFunction(_ metric: String) -> Elastic.Elasticsearch.Path.Nodes.Item.Usage.Item { .init(contract: contract, nodeId: nodeId, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.Usage.Item {
    public func get(timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesUsageResponseBase {
        try await self.contract.nodes.usage.get(nodeId: self.nodeId, metric: self.metric, ElasticElasticsearchContracts6.Nodes.Usage.Request.GetNodeIdMetricQuery(timeout: timeout))
    }
}
