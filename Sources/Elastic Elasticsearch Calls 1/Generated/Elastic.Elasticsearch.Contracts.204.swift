import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON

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
        input: Elastic.Elasticsearch.InferenceEmbeddingInput,
        timeout: String? = nil,
        inputType: String? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceEmbeddingInferenceResult {
        try await self.contract.inference.embeddingValue(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues.CallAsFunction(input: input, inputType: inputType, taskSettings: taskSettings)
        )
    }
}
