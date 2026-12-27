public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct GroqInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let groqInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func groqInference(_ taskType: String, _ groqInferenceId: String) -> Elastic.Elasticsearch.Path.GroqInference {
        .init(contract: contract, taskType: taskType, groqInferenceId: groqInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.GroqInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoGroq {
        try await self.contract.inference.replace(taskType: self.taskType, groqInferenceId: self.groqInferenceId, query, request)
    }
}
