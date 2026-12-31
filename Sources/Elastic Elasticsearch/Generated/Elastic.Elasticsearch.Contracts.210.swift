public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct GooglevertexaiInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let googlevertexaiInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func googlevertexaiInference(_ taskType: String, _ googlevertexaiInferenceId: String) -> Elastic.Elasticsearch.Path.GooglevertexaiInference {
        .init(contract: contract, taskType: taskType, googlevertexaiInferenceId: googlevertexaiInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.GooglevertexaiInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceGoogleVertexAIServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceGoogleVertexAITaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoGoogleVertexAI {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            googlevertexaiInferenceId: self.googlevertexaiInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceId(
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }
}
