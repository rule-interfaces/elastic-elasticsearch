public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct MistralInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let mistralInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func mistralInference(_ taskType: String, _ mistralInferenceId: String) -> Elastic.Elasticsearch.Path.MistralInference {
        .init(contract: contract, taskType: taskType, mistralInferenceId: mistralInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.MistralInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceMistralServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoMistral {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            mistralInferenceId: self.mistralInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings)
        )
    }
}
