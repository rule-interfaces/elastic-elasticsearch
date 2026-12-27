public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct CustomInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let customInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func customInference(_ taskType: String, _ customInferenceId: String) -> Elastic.Elasticsearch.Path.CustomInference {
        .init(contract: contract, taskType: taskType, customInferenceId: customInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.CustomInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceCustomServiceSettings,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceCustomTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoCustom {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            customInferenceId: self.customInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCustomInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings, taskSettings: taskSettings)
        )
    }
}
