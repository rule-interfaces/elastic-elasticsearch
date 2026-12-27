public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct OpenaiInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let openaiInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func openaiInference(_ taskType: String, _ openaiInferenceId: String) -> Elastic.Elasticsearch.Path.OpenaiInference {
        .init(contract: contract, taskType: taskType, openaiInferenceId: openaiInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.OpenaiInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoOpenAI {
        try await self.contract.inference.replace(taskType: self.taskType, openaiInferenceId: self.openaiInferenceId, query, request)
    }
}
