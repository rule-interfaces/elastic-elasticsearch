public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public struct Cancel: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorSyncJobId: String
    }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public var cancel: Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.Cancel { .init(contract: contract, connectorSyncJobId: connectorSyncJobId) }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.Cancel {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.SyncJob.Cancel.Reply.CallAsFunction {
        try await self.contract.connector.syncJob.cancel(connectorSyncJobId: self.connectorSyncJobId)
    }
}
