public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct AmazonbedrockInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let amazonbedrockInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func amazonbedrockInference(_ taskType: String, _ amazonbedrockInferenceId: String) -> Elastic.Elasticsearch.Path.AmazonbedrockInference {
        .init(contract: contract, taskType: taskType, amazonbedrockInferenceId: amazonbedrockInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.AmazonbedrockInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAmazonBedrock {
        try await self.contract.inference.replace(taskType: self.taskType, amazonbedrockInferenceId: self.amazonbedrockInferenceId, query, request)
    }
}
