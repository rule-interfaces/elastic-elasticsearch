public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Stream
public import JSON

extension Elastic.Elasticsearch.Path.Inference.ChatCompletion {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.ChatCompletion {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.ChatCompletion.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.ChatCompletion.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceChatCompletionInferenceResult {
        try await self.contract.inference.chatCompletion(inferenceId: self.inferenceId, query, request)
    }

    public func stream(
        _ query: ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.StreamQuery,
        _ request: ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.Stream
    ) async throws(Elastic.Elasticsearch.Failure) -> HTTP.Stream<JSON, Elastic.Elasticsearch.Failure> {
        try await self.contract.inference.chatCompletion.stream(inferenceId: self.inferenceId, query, request)
    }
}
