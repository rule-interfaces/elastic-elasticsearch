public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Inference.Embedding {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.Embedding {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.Embedding.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.Embedding.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceEmbeddingInferenceResult {
        try await self.contract.inference.embeddingValue(inferenceId: self.inferenceId, query, request)
    }
}
