import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path.Inference.ItemStep {
    public struct Update: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.ItemStep {
    public var update: Elastic.Elasticsearch.Path.Inference.ItemStep.Update { .init(contract: contract, taskType: taskType, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.ItemStep.Update {
    public func replace(
        service: String,
        serviceSettings: JSON,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo {
        try await self.contract.inference.update.replace(
            taskType: self.taskType,
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceTaskTypeQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceTaskType(service: service, serviceSettings: serviceSettings, chunkingSettings: chunkingSettings, taskSettings: taskSettings)
        )
    }
}
