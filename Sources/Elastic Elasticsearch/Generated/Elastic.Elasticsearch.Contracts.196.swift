public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Name: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var name: Elastic.Elasticsearch.Path.ConnectorStep.Name { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Name {
    public func replace(name: String? = nil, description: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Name.Reply.Replace {
        try await self.contract.connector.name.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Name.Request.Replace(name: name, description: description))
    }
}
