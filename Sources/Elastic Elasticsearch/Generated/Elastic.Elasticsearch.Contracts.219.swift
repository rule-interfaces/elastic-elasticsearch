public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct ElasticsearchInference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let elasticsearchInferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func elasticsearchInference(_ taskType: String, _ elasticsearchInferenceId: String) -> Elastic.Elasticsearch.Path.ElasticsearchInference {
        .init(contract: contract, taskType: taskType, elasticsearchInferenceId: elasticsearchInferenceId)
    }
}

extension Elastic.Elasticsearch.Path.ElasticsearchInference {
    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoElasticsearch {
        try await self.contract.inference.replace(taskType: self.taskType, elasticsearchInferenceId: self.elasticsearchInferenceId, query, request)
    }
}
