public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch.Path.Inference.SparseEmbedding {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.SparseEmbedding {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.SparseEmbedding.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.SparseEmbedding.Item {
    public func callAsFunction(
        input: ElasticElasticsearchContracts4.Inference.SparseEmbedding.RequestValues.CallAsFunction.Input,
        timeout: String? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceSparseEmbeddingInferenceResult {
        try await self.contract.inference.sparseEmbedding(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.SparseEmbedding.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.SparseEmbedding.RequestValues.CallAsFunction(input: input, taskSettings: taskSettings)
        )
    }
}
