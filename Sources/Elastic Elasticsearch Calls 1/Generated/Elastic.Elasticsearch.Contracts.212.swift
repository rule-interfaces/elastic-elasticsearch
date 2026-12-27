public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Inference.Item {
    public struct Update: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.Item {
    public var update: Elastic.Elasticsearch.Path.Inference.Item.Update { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.Item.Update {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo {
        try await self.contract.inference.update.replace(inferenceId: self.inferenceId, query, request)
    }
}
