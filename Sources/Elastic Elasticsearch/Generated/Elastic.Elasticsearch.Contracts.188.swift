public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Filtering: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var filtering: Elastic.Elasticsearch.Path.ConnectorStep.Filtering { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Filtering {
    public func replace(
        filtering: [Elastic.Elasticsearch.ConnectorFilteringConfig]? = nil,
        rules: [Elastic.Elasticsearch.ConnectorFilteringRule]? = nil,
        advancedSnippet: Elastic.Elasticsearch.ConnectorFilteringAdvancedSnippet? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Filtering.Reply.Replace {
        try await self.contract.connector.filtering.replace(
            connectorId: self.connectorId,
            ElasticElasticsearchContracts2.Connector.Filtering.Request.Replace(filtering: filtering, rules: rules, advancedSnippet: advancedSnippet)
        )
    }
}
