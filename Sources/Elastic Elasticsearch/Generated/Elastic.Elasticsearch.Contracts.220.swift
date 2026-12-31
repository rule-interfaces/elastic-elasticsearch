public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct WatsonxInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let watsonxInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func watsonxInference(_ taskType: String, _ watsonxInferenceId: String) -> Elastic.Elasticsearch.Path.WatsonxInference {
        .init(contract: contract, taskType: taskType, watsonxInferenceId: watsonxInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.WatsonxInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceWatsonxServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoWatsonx {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            watsonxInferenceId: self.watsonxInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings)
        )
    }
}
