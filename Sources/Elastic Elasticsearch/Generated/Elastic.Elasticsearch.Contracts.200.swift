public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct ServiceType: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var serviceType: Elastic.Elasticsearch.Path.ConnectorStep.ServiceType { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.ServiceType {
    public func replace(serviceType: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.ServiceType.Reply.Replace {
        try await self.contract.connector.serviceType.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.ServiceType.Request.Replace(serviceType: serviceType))
    }
}
