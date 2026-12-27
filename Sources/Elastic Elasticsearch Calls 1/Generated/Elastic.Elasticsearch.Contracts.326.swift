import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public struct MaxArchiveVersion: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
        package let maxArchiveVersion: Int64
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public func maxArchiveVersion(_ maxArchiveVersion: Int64) -> Elastic.Elasticsearch.Path.Nodes.Item.MaxArchiveVersion {
        .init(contract: contract, nodeId: nodeId, maxArchiveVersion: maxArchiveVersion)
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.MaxArchiveVersion {
    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesClearRepositoriesMeteringArchiveResponseBase {
        try await self.contract.nodes.repositoriesMetering.delete(nodeId: self.nodeId, maxArchiveVersion: self.maxArchiveVersion)
    }
}
