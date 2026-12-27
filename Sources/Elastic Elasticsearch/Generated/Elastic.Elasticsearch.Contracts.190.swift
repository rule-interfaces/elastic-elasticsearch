public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.ConnectorStep.Filtering {
    public struct Validation: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Filtering {
    public var validation: Elastic.Elasticsearch.Path.ConnectorStep.Filtering.Validation { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Filtering.Validation {
    public func replace(
        validation: Elastic.Elasticsearch.ConnectorFilteringRulesValidation
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Filtering.Validation.Reply.Replace {
        try await self.contract.connector.filtering.validation.replace(
            connectorId: self.connectorId,
            ElasticElasticsearchContracts2.Connector.Filtering.Validation.Request.Replace(validation: validation)
        )
    }
}
