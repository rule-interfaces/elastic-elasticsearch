public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct CohereInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let cohereInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func cohereInference(_ taskType: String, _ cohereInferenceId: String) -> Elastic.Elasticsearch.Path.CohereInference {
        .init(contract: contract, taskType: taskType, cohereInferenceId: cohereInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.CohereInference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceCohereServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceCohereTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoCohere {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            cohereInferenceId: self.cohereInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceId(serviceSettings: serviceSettings, chunkingSettings: chunkingSettings, taskSettings: taskSettings)
        )
    }
}
