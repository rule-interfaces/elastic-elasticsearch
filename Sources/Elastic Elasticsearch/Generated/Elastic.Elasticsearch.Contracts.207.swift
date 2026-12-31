public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct ElserInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let elserInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func elserInference(_ taskType: String, _ elserInferenceId: String) -> Elastic.Elasticsearch.Path.ElserInference {
        .init(contract: contract, taskType: taskType, elserInferenceId: elserInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.ElserInference {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceElserServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoELSER {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            elserInferenceId: self.elserInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings)
        )
    }
}
