public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Node {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Node {
    public var stats: Elastic.Elasticsearch.Path.Ml.Node.Stats { .init(contract: contract, nodeId: nodeId) }
}

extension Elastic.Elasticsearch.Path.Ml.Node.Stats {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Memory.Stats.Reply.GetNodeId {
        try await self.contract.ml.memory.stats.get(nodeId: self.nodeId, ElasticElasticsearchContracts5.Ml.Memory.Stats.Request.GetNodeIdQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
