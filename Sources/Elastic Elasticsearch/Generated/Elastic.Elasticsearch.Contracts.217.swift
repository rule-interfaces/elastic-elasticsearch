public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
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
        serviceSettings: Elastic.Elasticsearch.InferenceOpenAIServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceOpenAITaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoOpenAI {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            openaiInferenceId: self.openaiInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings, taskSettings: taskSettings)
        )
    }
}
