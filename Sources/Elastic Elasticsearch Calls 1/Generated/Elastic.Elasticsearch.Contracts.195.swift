import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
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
        messages: [Elastic.Elasticsearch.InferenceMessage],
        timeout: String? = nil,
        model: String? = nil,
        maxCompletionTokens: Int64? = nil,
        reasoning: Elastic.Elasticsearch.InferenceReasoning? = nil,
        cacheControl: Elastic.Elasticsearch.InferenceCacheControl? = nil,
        sessionId: String? = nil,
        stop: [String]? = nil,
        temperature: Double? = nil,
        toolChoice: Elastic.Elasticsearch.InferenceCompletionToolType? = nil,
        tools: [Elastic.Elasticsearch.InferenceCompletionTool]? = nil,
        topP: Double? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceChatCompletionInferenceResult {
        try await self.contract.inference.chatCompletion(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.CallAsFunction(
                messages: messages,
                model: model,
                maxCompletionTokens: maxCompletionTokens,
                reasoning: reasoning,
                cacheControl: cacheControl,
                sessionId: sessionId,
                stop: stop,
                temperature: temperature,
                toolChoice: toolChoice,
                tools: tools,
                topP: topP
            )
        )
    }

    public func stream(
        messages: [Elastic.Elasticsearch.InferenceMessage],
        timeout: String? = nil,
        model: String? = nil,
        maxCompletionTokens: Int64? = nil,
        reasoning: Elastic.Elasticsearch.InferenceReasoning? = nil,
        cacheControl: Elastic.Elasticsearch.InferenceCacheControl? = nil,
        sessionId: String? = nil,
        stop: [String]? = nil,
        temperature: Double? = nil,
        toolChoice: Elastic.Elasticsearch.InferenceCompletionToolType? = nil,
        tools: [Elastic.Elasticsearch.InferenceCompletionTool]? = nil,
        topP: Double? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> HTTP.Stream<JSON, Elastic.Elasticsearch.Failure> {
        try await self.contract.inference.chatCompletion.stream(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.StreamQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.Stream(
                messages: messages,
                model: model,
                maxCompletionTokens: maxCompletionTokens,
                reasoning: reasoning,
                cacheControl: cacheControl,
                sessionId: sessionId,
                stop: stop,
                temperature: temperature,
                toolChoice: toolChoice,
                tools: tools,
                topP: topP
            )
        )
    }
}
