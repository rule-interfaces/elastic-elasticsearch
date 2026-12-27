public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Connector {
    public struct SyncJob: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Connector {
    public var syncJob: Elastic.Elasticsearch.Path.Connector.SyncJob { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Connector.SyncJob {
    public func list(
        from: Int64? = nil,
        size: Int64? = nil,
        status: ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.Status? = nil,
        connectorId: String? = nil,
        jobType: ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.SyncJob.Reply.List {
        try await self.contract.connector.syncJob.list(
            ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery(from: from, size: size, status: status, connectorId: connectorId, jobType: jobType)
        )
    }

    public func create(
        id: String,
        jobType: ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.JobType? = nil,
        triggerMethod: ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.TriggerMethod? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.SyncJob.Reply.Create {
        try await self.contract.connector.syncJob.create(ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create(id: id, jobType: jobType, triggerMethod: triggerMethod))
    }
}
