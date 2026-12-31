public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct NvidiaInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let nvidiaInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func nvidiaInference(_ taskType: String, _ nvidiaInferenceId: String) -> Elastic.Elasticsearch.Path.NvidiaInference {
        .init(contract: contract, taskType: taskType, nvidiaInferenceId: nvidiaInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.NvidiaInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceNvidiaServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceNvidiaTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoNvidia {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            nvidiaInferenceId: self.nvidiaInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings, taskSettings: taskSettings)
        )
    }
}
