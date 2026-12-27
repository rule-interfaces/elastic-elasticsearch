public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var status: Elastic.Elasticsearch.Path.ConnectorStep.Status { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Status {
    public func replace(
        status: ElasticElasticsearchContracts2.Connector.Status.Request.Replace.Status
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Status.Reply.Replace {
        try await self.contract.connector.status.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Status.Request.Replace(status: status))
    }
}
