public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct JinaaiInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let jinaaiInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func jinaaiInference(_ taskType: String, _ jinaaiInferenceId: String) -> Elastic.Elasticsearch.Path.JinaaiInference {
        .init(contract: contract, taskType: taskType, jinaaiInferenceId: jinaaiInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.JinaaiInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoJinaAi {
        try await self.contract.inference.replace(taskType: self.taskType, jinaaiInferenceId: self.jinaaiInferenceId, query, request)
    }
}
