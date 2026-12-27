import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public struct Claim: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorSyncJobId: String
    }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public var claim: Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.Claim { .init(contract: contract, connectorSyncJobId: connectorSyncJobId) }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.Claim {
    public func replace(workerHostname: String, syncCursor: JSON? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.connector.syncJob.claim.replace(
            connectorSyncJobId: self.connectorSyncJobId,
            ElasticElasticsearchContracts2.Connector.SyncJob.Claim.Request.Replace(workerHostname: workerHostname, syncCursor: syncCursor)
        )
    }
}
