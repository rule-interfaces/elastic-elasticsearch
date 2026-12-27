public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct OpenshiftaiInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let openshiftaiInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func openshiftaiInference(_ taskType: String, _ openshiftaiInferenceId: String) -> Elastic.Elasticsearch.Path.OpenshiftaiInference {
        .init(contract: contract, taskType: taskType, openshiftaiInferenceId: openshiftaiInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.OpenshiftaiInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoOpenShiftAi {
        try await self.contract.inference.replace(taskType: self.taskType, openshiftaiInferenceId: self.openshiftaiInferenceId, query, request)
    }
}
