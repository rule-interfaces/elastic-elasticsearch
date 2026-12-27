public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Cluster {
    public struct PendingTasks: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public var pendingTasks: Elastic.Elasticsearch.Path.Cluster.PendingTasks { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster.PendingTasks {
    public func get(local: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.PendingTasks.Reply.Get {
        try await self.contract.cluster.pendingTasks.get(ElasticElasticsearchContracts1.Cluster.PendingTasks.Request.GetQuery(local: local, masterTimeout: masterTimeout))
    }
}
