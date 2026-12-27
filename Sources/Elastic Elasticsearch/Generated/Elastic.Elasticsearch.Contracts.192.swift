public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Configuration: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var configuration: Elastic.Elasticsearch.Path.ConnectorStep.Configuration { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Configuration {
    public func replace(
        configuration: [String: Elastic.Elasticsearch.ConnectorConnectorConfigProperties]? = nil,
        values: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Configuration.Reply.Replace {
        try await self.contract.connector.configuration.replace(
            connectorId: self.connectorId,
            ElasticElasticsearchContracts2.Connector.Configuration.Request.Replace(configuration: configuration, values: values)
        )
    }
}
