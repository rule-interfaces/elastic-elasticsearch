public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch.Path.Inference.TextEmbedding {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.TextEmbedding {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.TextEmbedding.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.TextEmbedding.Item {
    public func callAsFunction(
        input: ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunction.Input,
        timeout: String? = nil,
        inputType: String? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceTextEmbeddingInferenceResult {
        try await self.contract.inference.textEmbedding(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunction(input: input, inputType: inputType, taskSettings: taskSettings)
        )
    }
}
