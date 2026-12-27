import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public struct Usage: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public var usage: Elastic.Elasticsearch.Path.Nodes.Item.Usage { .init(contract: contract, nodeId: nodeId) }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.Usage {
    public func get(timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesUsageResponseBase {
        try await self.contract.nodes.usage.get(nodeId: self.nodeId, ElasticElasticsearchContracts6.Nodes.Usage.Request.GetNodeIdQuery(timeout: timeout))
    }
}
