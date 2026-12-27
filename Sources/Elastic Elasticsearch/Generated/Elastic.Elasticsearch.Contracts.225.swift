public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct HuggingfaceInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let huggingfaceInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func huggingfaceInference(_ taskType: String, _ huggingfaceInferenceId: String) -> Elastic.Elasticsearch.Path.HuggingfaceInference {
        .init(contract: contract, taskType: taskType, huggingfaceInferenceId: huggingfaceInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.HuggingfaceInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoHuggingFace {
        try await self.contract.inference.replace(taskType: self.taskType, huggingfaceInferenceId: self.huggingfaceInferenceId, query, request)
    }
}
