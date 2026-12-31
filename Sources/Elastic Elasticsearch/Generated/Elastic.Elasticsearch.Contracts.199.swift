public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct AnthropicInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let anthropicInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func anthropicInference(_ taskType: String, _ anthropicInferenceId: String) -> Elastic.Elasticsearch.Path.AnthropicInference {
        .init(contract: contract, taskType: taskType, anthropicInferenceId: anthropicInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.AnthropicInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceAnthropicServiceSettings,
        timeout: String? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceAnthropicTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAnthropic {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            anthropicInferenceId: self.anthropicInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceId(serviceSettings: serviceSettings, taskSettings: taskSettings)
        )
    }
}
