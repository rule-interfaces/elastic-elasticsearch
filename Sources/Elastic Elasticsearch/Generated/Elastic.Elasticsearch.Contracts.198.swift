public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public struct Pipeline: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let connectorId: String
    }
}

extension Elastic.Elasticsearch.Path.ConnectorStep {
    public var pipeline: Elastic.Elasticsearch.Path.ConnectorStep.Pipeline { .init(contract: contract, connectorId: connectorId) }
}

extension Elastic.Elasticsearch.Path.ConnectorStep.Pipeline {
    public func replace(pipeline: Elastic.Elasticsearch.ConnectorIngestPipelineParams) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.Pipeline.Reply.Replace {
        try await self.contract.connector.pipeline.replace(connectorId: self.connectorId, ElasticElasticsearchContracts2.Connector.Pipeline.Request.Replace(pipeline: pipeline))
    }
}
