public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct FireworksaiInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let fireworksaiInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func fireworksaiInference(_ taskType: String, _ fireworksaiInferenceId: String) -> Elastic.Elasticsearch.Path.FireworksaiInference {
        .init(contract: contract, taskType: taskType, fireworksaiInferenceId: fireworksaiInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.FireworksaiInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceFireworksAIServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceFireworksAITaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoFireworksAI {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            fireworksaiInferenceId: self.fireworksaiInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceId(
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }
}
