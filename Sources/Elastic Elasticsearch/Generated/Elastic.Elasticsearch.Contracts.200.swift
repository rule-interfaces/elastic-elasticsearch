public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct AzureaistudioInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let azureaistudioInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func azureaistudioInference(_ taskType: String, _ azureaistudioInferenceId: String) -> Elastic.Elasticsearch.Path.AzureaistudioInference {
        .init(contract: contract, taskType: taskType, azureaistudioInferenceId: azureaistudioInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.AzureaistudioInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceAzureAiStudioServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceAzureAiStudioTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAzureAIStudio {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            azureaistudioInferenceId: self.azureaistudioInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceId(
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }
}
