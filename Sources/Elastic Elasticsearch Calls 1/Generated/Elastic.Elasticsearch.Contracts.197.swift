public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import JSON

extension Elastic.Elasticsearch.Path.Inference.Completion {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.Completion {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.Completion.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.Completion.Item {
    public func callAsFunction(
        input: ElasticElasticsearchContracts4.Inference.Completion.RequestValues.CallAsFunction.Input,
        timeout: String? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceCompletionInferenceResult {
        try await self.contract.inference.completion(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.Completion.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.Completion.RequestValues.CallAsFunction(input: input, taskSettings: taskSettings)
        )
    }

    public func stream(
        input: ElasticElasticsearchContracts4.Inference.Completion.RequestValues.Stream.Input,
        timeout: String? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> HTTP.Stream<JSON, Elastic.Elasticsearch.Failure> {
        try await self.contract.inference.completion.stream(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.Completion.RequestValues.StreamQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.Completion.RequestValues.Stream(input: input, taskSettings: taskSettings)
        )
    }
}
