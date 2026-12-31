public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct LlamaInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let llamaInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func llamaInference(_ taskType: String, _ llamaInferenceId: String) -> Elastic.Elasticsearch.Path.LlamaInference {
        .init(contract: contract, taskType: taskType, llamaInferenceId: llamaInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.LlamaInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceLlamaServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoLlama {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            llamaInferenceId: self.llamaInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings)
        )
    }
}
