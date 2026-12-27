import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public struct RepositoriesMetering: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public var repositoriesMetering: Elastic.Elasticsearch.Path.Nodes.Item.RepositoriesMetering { .init(contract: contract, nodeId: nodeId) }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.RepositoriesMetering {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesGetRepositoriesMeteringInfoResponseBase {
        try await self.contract.nodes.repositoriesMetering.get(nodeId: self.nodeId)
    }
}
