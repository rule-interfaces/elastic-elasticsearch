public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Features: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var features: Elastic.Elasticsearch.Path.ConnectorStep.Features { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Features {
    public func replace(features: Elastic.Elasticsearch.ConnectorConnectorFeatures) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Features.Reply.Replace {
        try await self.contract.connector.features.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Features.Request.Replace(features: features))
    }
}
