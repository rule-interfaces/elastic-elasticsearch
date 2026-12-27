public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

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
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskTypeQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceResult {
        try await self.contract.inference(taskType: self.taskType, inferenceId: self.inferenceId, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo {
        try await self.contract.inference.replace(taskType: self.taskType, inferenceId: self.inferenceId, query, request)
    }

    public func delete(dryRun: Bool? = nil, force: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDeleteInferenceEndpointResult {
        try await self.contract.inference.delete(
            taskType: self.taskType,
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.DeleteTaskTypeQuery(dryRun: dryRun, force: force)
        )
    }
}
