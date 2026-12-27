public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct IndexName: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var indexName: Elastic.Elasticsearch.Path.ConnectorStep.IndexName { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.IndexName {
    public func replace(
        indexName: ElasticElasticsearchContracts2.Connector.IndexName.Request.Replace.IndexName
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.IndexName.Reply.Replace {
        try await self.contract.connector.indexName.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.IndexName.Request.Replace(indexName: indexName))
    }
}
