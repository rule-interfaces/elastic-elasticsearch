public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Transform {
    public struct NodeStats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Transform {
    public var nodeStats: Elastic.Elasticsearch.Path.Transform.NodeStats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Transform.NodeStats {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.TransformGetNodeStatsTransformNodeFullStats { try await self.contract.transform.nodeStats.get() }
}
