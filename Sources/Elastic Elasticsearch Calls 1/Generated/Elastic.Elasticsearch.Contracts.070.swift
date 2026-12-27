public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Cluster.Health {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Cluster.Health {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Cluster.Health.Item { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Cluster.Health.Item {
    public func get(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        level: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.Level? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
        waitForEvents: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.WaitForEvents? = nil,
        waitForNodes: Elastic.Elasticsearch.ClusterHealthWaitForNodesForm? = nil,
        waitForNoInitializingShards: Bool? = nil,
        waitForNoRelocatingShards: Bool? = nil,
        waitForStatus: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.WaitForStatus? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ClusterHealthHealthResponseBody {
        try await self.contract.cluster.health.get(
            index: self.index,
            ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery(
                expandWildcards: expandWildcards,
                level: level,
                local: local,
                masterTimeout: masterTimeout,
                timeout: timeout,
                waitForActiveShards: waitForActiveShards,
                waitForEvents: waitForEvents,
                waitForNodes: waitForNodes,
                waitForNoInitializingShards: waitForNoInitializingShards,
                waitForNoRelocatingShards: waitForNoRelocatingShards,
                waitForStatus: waitForStatus
            )
        )
    }
}
