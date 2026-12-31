public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct DeepseekInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let deepseekInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func deepseekInference(_ taskType: String, _ deepseekInferenceId: String) -> Elastic.Elasticsearch.Path.DeepseekInference {
        .init(contract: contract, taskType: taskType, deepseekInferenceId: deepseekInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.DeepseekInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceDeepSeekServiceSettings,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoDeepSeek {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            deepseekInferenceId: self.deepseekInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceId(serviceSettings: serviceSettings)
        )
    }
}
