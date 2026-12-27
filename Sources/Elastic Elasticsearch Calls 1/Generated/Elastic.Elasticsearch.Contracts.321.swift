public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public struct HotThreads: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public var hotThreads: Elastic.Elasticsearch.Path.Nodes.Item.HotThreads { .init(contract: contract, nodeId: nodeId) }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.HotThreads {
    public func get(
        ignoreIdleThreads: Bool? = nil,
        interval: String? = nil,
        snapshots: Int64? = nil,
        threads: Int64? = nil,
        timeout: String? = nil,
        type: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.TypeValue? = nil,
        sort: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.Sort? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> String {
        try await self.contract.nodes.hotThreads.get(
            nodeId: self.nodeId,
            ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery(
                ignoreIdleThreads: ignoreIdleThreads,
                interval: interval,
                snapshots: snapshots,
                threads: threads,
                timeout: timeout,
                type: type,
                sort: sort
            )
        )
    }
}
