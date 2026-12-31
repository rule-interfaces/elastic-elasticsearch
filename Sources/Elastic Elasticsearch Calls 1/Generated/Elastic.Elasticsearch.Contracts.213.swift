public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path.Inference {
    public struct ItemStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public func callAsFunction(_ taskType: String, _ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.ItemStep { .init(contract: contract, taskType: taskType, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.ItemStep {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Inference.Reply.GetTaskType {
        try await self.contract.inference.get(taskType: self.taskType, inferenceId: self.inferenceId)
    }

    public func callAsFunction(
        input: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType.Input,
        timeout: String? = nil,
        query: String? = nil,
        inputType: String? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceResult {
        try await self.contract.inference(
            taskType: self.taskType,
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskTypeQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType(input: input, query: query, inputType: inputType, taskSettings: taskSettings)
        )
    }

    public func replace(
        service: String,
        serviceSettings: JSON,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeInferenceId(
                service: service,
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }

    public func delete(dryRun: Bool? = nil, force: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDeleteInferenceEndpointResult {
        try await self.contract.inference.delete(
            taskType: self.taskType,
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.DeleteTaskTypeQuery(dryRun: dryRun, force: force)
        )
    }
}
