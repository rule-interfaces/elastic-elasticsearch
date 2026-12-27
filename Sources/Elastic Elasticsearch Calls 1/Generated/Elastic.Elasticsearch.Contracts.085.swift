import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Connector {
    public struct ConnectorSyncJob: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorSyncJobId: String
    }
}

extension Elastic.Elasticsearch.Path.Connector {
    public func connectorSyncJob(_ connectorSyncJobId: String) -> Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob { .init(contract: contract, connectorSyncJobId: connectorSyncJobId) }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ConnectorConnectorSyncJob {
        try await self.contract.connector.syncJob.get(connectorSyncJobId: self.connectorSyncJobId)
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.connector.syncJob.delete(connectorSyncJobId: self.connectorSyncJobId)
    }
}
