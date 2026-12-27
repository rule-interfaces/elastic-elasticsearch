public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Error: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var error: Elastic.Elasticsearch.Path.ConnectorStep.Error { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Error {
    public func replace(
        error: ElasticElasticsearchContracts2.Connector.Error.Request.Replace.Error
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Error.Reply.Replace {
        try await self.contract.connector.error.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Error.Request.Replace(error: error))
    }
}
