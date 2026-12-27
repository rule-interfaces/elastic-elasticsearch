public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct ContextualaiInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let contextualaiInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func contextualaiInference(_ taskType: String, _ contextualaiInferenceId: String) -> Elastic.Elasticsearch.Path.ContextualaiInference {
        .init(contract: contract, taskType: taskType, contextualaiInferenceId: contextualaiInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.ContextualaiInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoContextualAi {
        try await self.contract.inference.replace(taskType: self.taskType, contextualaiInferenceId: self.contextualaiInferenceId, query, request)
    }
}
