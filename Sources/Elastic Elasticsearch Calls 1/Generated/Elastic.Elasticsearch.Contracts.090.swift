import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorSyncJobId: String
    }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob {
    public var stats: Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.Stats { .init(contract: contract, connectorSyncJobId: connectorSyncJobId) }
}

extension Elastic.Elasticsearch.Path.Connector.ConnectorSyncJob.Stats {
    public func replace(
        deletedDocumentCount: Int64,
        indexedDocumentCount: Int64,
        indexedDocumentVolume: Int64,
        lastSeen: Elastic.Elasticsearch.Duration? = nil,
        metadata: [String: JSON]? = nil,
        totalDocumentCount: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.connector.syncJob.stats.replace(
            connectorSyncJobId: self.connectorSyncJobId,
            ElasticElasticsearchContracts2.Connector.SyncJob.Stats.Request.Replace(
                deletedDocumentCount: deletedDocumentCount,
                indexedDocumentCount: indexedDocumentCount,
                indexedDocumentVolume: indexedDocumentVolume,
                lastSeen: lastSeen,
                metadata: metadata,
                totalDocumentCount: totalDocumentCount
            )
        )
    }
}
