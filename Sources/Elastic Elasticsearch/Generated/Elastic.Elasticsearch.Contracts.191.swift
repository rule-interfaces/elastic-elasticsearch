public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct ApiKeyId: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var apiKeyId: Elastic.Elasticsearch.Path.ConnectorStep.ApiKeyId { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.ApiKeyId {
    public func replace(apiKeyId: String? = nil, apiKeySecretId: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.ApiKeyId.Reply.Replace {
        try await self.contract.connector.apiKeyId.replace(
            connectorId: self.connectorId,
            ElasticElasticsearchContracts2.Connector.ApiKeyId.Request.Replace(apiKeyId: apiKeyId, apiKeySecretId: apiKeySecretId)
        )
    }
}
