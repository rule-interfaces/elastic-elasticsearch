public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep.Filtering {
    public struct Activate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Filtering {
    public var activate: Elastic.Elasticsearch.Path.ConnectorStep.Filtering.Activate { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Filtering.Activate {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Filtering.Activate.Reply.CallAsFunction {
        try await self.contract.connector.filtering.activate(connectorId: self.connectorId)
    }
}
