import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public struct CheckIn: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorSyncJobId: String
    }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public var checkIn: Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.CheckIn { .init(contract: contract, connectorSyncJobId: connectorSyncJobId) }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.CheckIn {
    public func replace() async throws(Elastic.Elasticsearch.Failure) -> JSON { try await self.contract.connector.syncJob.checkIn.replace(connectorSyncJobId: self.connectorSyncJobId) }
}
