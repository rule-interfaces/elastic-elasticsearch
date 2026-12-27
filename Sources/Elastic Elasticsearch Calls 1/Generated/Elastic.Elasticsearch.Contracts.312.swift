public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Nodes {
    public struct HotThreads: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Nodes {
    public var hotThreads: Elastic.Elasticsearch.Path.Nodes.HotThreads { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Nodes.HotThreads {
    public func get(
        ignoreIdleThreads: Bool? = nil,
        interval: String? = nil,
        snapshots: Int64? = nil,
        threads: Int64? = nil,
        timeout: String? = nil,
        type: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.TypeValue? = nil,
        sort: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.Sort? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> String {
        try await self.contract.nodes.hotThreads.get(
            ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery(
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
