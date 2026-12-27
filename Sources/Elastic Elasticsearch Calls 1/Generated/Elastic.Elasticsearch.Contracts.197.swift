public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Stream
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
        _ query: ElasticElasticsearchContracts4.Inference.Completion.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts4.Inference.Completion.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceCompletionInferenceResult {
        try await self.contract.inference.completion(inferenceId: self.inferenceId, query, request)
    }

    public func stream(
        _ query: ElasticElasticsearchContracts4.Inference.Completion.RequestValues.StreamQuery,
        _ request: ElasticElasticsearchContracts4.Inference.Completion.RequestValues.Stream
    ) async throws(Elastic.Elasticsearch.Failure) -> HTTP.Stream<JSON, Elastic.Elasticsearch.Failure> {
        try await self.contract.inference.completion.stream(inferenceId: self.inferenceId, query, request)
    }
}
