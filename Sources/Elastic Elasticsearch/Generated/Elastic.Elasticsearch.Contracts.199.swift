public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Scheduling: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var scheduling: Elastic.Elasticsearch.Path.ConnectorStep.Scheduling { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Scheduling {
    public func replace(
        scheduling: Elastic.Elasticsearch.ConnectorSchedulingConfiguration
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Scheduling.Reply.Replace {
        try await self.contract.connector.scheduling.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Scheduling.Request.Replace(scheduling: scheduling))
    }
}
