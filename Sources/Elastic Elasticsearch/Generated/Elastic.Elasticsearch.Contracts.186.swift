public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct ConnectorStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func connector(_ connectorId: String) -> Elastic.Elasticsearch.Path.ConnectorStep { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public func get(includeDeleted: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ConnectorConnector {
        try await self.contract.connector.get(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Request.GetQuery(includeDeleted: includeDeleted))
    }

    public func replace(
        description: String? = nil,
        indexName: String? = nil,
        isNative: Bool? = nil,
        language: String? = nil,
        name: String? = nil,
        serviceType: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Reply.ReplaceConnectorId {
        try await self.contract.connector.replace(
            connectorId: self.connectorId,
            ElasticElasticsearchContracts2.Connector.Request.ReplaceConnectorId(
                description: description,
                indexName: indexName,
                isNative: isNative,
                language: language,
                name: name,
                serviceType: serviceType
            )
        )
    }

    public func delete(deleteSyncJobs: Bool? = nil, hard: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.connector.delete(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Request.DeleteQuery(deleteSyncJobs: deleteSyncJobs, hard: hard))
    }
}
