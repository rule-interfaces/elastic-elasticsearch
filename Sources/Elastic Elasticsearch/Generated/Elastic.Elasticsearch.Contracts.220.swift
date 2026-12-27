public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct ElserInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let elserInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func elserInference(_ taskType: String, _ elserInferenceId: String) -> Elastic.Elasticsearch.Path.ElserInference {
        .init(contract: contract, taskType: taskType, elserInferenceId: elserInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.ElserInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoELSER {
        try await self.contract.inference.replace(taskType: self.taskType, elserInferenceId: self.elserInferenceId, query, request)
    }
}
