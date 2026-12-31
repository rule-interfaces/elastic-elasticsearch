public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct AzureopenaiInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let azureopenaiInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func azureopenaiInference(_ taskType: String, _ azureopenaiInferenceId: String) -> Elastic.Elasticsearch.Path.AzureopenaiInference {
        .init(contract: contract, taskType: taskType, azureopenaiInferenceId: azureopenaiInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.AzureopenaiInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceAzureOpenAIServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceAzureOpenAITaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAzureOpenAI {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            azureopenaiInferenceId: self.azureopenaiInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceId(
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }
}
