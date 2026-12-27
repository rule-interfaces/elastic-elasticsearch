public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct AmazonsagemakerInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let amazonsagemakerInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func amazonsagemakerInference(_ taskType: String, _ amazonsagemakerInferenceId: String) -> Elastic.Elasticsearch.Path.AmazonsagemakerInference {
        .init(contract: contract, taskType: taskType, amazonsagemakerInferenceId: amazonsagemakerInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.AmazonsagemakerInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAmazonSageMaker {
        try await self.contract.inference.replace(taskType: self.taskType, amazonsagemakerInferenceId: self.amazonsagemakerInferenceId, query, request)
    }
}
