public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct HuggingfaceInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let huggingfaceInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func huggingfaceInference(_ taskType: String, _ huggingfaceInferenceId: String) -> Elastic.Elasticsearch.Path.HuggingfaceInference {
        .init(contract: contract, taskType: taskType, huggingfaceInferenceId: huggingfaceInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.HuggingfaceInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceHuggingFaceServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceHuggingFaceTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoHuggingFace {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            huggingfaceInferenceId: self.huggingfaceInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceId(
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }
}
