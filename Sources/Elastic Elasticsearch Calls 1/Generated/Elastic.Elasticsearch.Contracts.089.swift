import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public struct Error: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorSyncJobId: String
    }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public var error: Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.Error { .init(contract: contract, connectorSyncJobId: connectorSyncJobId) }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.Error {
    public func replace(error: String) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.connector.syncJob.error.replace(connectorSyncJobId: self.connectorSyncJobId, ElasticElasticsearchContracts2.Connector.SyncJob.Error.Request.Replace(error: error))
    }
}
