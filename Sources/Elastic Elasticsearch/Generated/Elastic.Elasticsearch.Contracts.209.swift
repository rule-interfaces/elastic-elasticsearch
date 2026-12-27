public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct AlibabacloudInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let alibabacloudInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func alibabacloudInference(_ taskType: String, _ alibabacloudInferenceId: String) -> Elastic.Elasticsearch.Path.AlibabacloudInference {
        .init(contract: contract, taskType: taskType, alibabacloudInferenceId: alibabacloudInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.AlibabacloudInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAlibabaCloudAI {
        try await self.contract.inference.replace(taskType: self.taskType, alibabacloudInferenceId: self.alibabacloudInferenceId, query, request)
    }
}
