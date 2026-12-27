public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct VoyageaiInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let voyageaiInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func voyageaiInference(_ taskType: String, _ voyageaiInferenceId: String) -> Elastic.Elasticsearch.Path.VoyageaiInference {
        .init(contract: contract, taskType: taskType, voyageaiInferenceId: voyageaiInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.VoyageaiInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoVoyageAI {
        try await self.contract.inference.replace(taskType: self.taskType, voyageaiInferenceId: self.voyageaiInferenceId, query, request)
    }
}
