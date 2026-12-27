public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct CheckIn: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var checkIn: Elastic.Elasticsearch.Path.ConnectorStep.CheckIn { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.CheckIn {
    public func replace() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.CheckIn.Reply.Replace {
        try await self.contract.connector.checkIn.replace(connectorId: self.connectorId)
    }
}
