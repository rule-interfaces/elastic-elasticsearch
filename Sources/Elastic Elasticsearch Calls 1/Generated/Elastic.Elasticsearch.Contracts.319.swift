import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Nodes {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes {
    public func callAsFunction(_ nodeId: String) -> Elastic.Elasticsearch.Path.Nodes.Item { .init(contract: contract, nodeId: nodeId) }
}

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public func get(flatSettings: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesInfoResponseBase {
        try await self.contract.nodes.get(nodeId: self.nodeId, ElasticElasticsearchContracts6.Nodes.Request.GetNodeIdQuery(flatSettings: flatSettings, timeout: timeout))
    }

    public func reloadSecureSettings(
        timeout: String? = nil,
        secureSettingsPassword: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesReloadSecureSettingsResponseBase {
        try await self.contract.nodes.reloadSecureSettingsNodeId(
            nodeId: self.nodeId,
            ElasticElasticsearchContracts6.Nodes.Request.ReloadSecureSettingsNodeIdQuery(timeout: timeout),
            ElasticElasticsearchContracts6.Nodes.Request.ReloadSecureSettingsNodeId(secureSettingsPassword: secureSettingsPassword)
        )
    }
}
