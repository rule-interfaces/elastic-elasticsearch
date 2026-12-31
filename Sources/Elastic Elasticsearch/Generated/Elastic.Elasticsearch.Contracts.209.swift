public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct GoogleaistudioInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let googleaistudioInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func googleaistudioInference(_ taskType: String, _ googleaistudioInferenceId: String) -> Elastic.Elasticsearch.Path.GoogleaistudioInference {
        .init(contract: contract, taskType: taskType, googleaistudioInferenceId: googleaistudioInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.GoogleaistudioInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceGoogleAiStudioServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoGoogleAIStudio {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            googleaistudioInferenceId: self.googleaistudioInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings)
        )
    }
}
