public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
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
        serviceSettings: Elastic.Elasticsearch.InferenceElasticsearchServiceSettings,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceElasticsearchTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoElasticsearch {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            elasticsearchInferenceId: self.elasticsearchInferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceId(
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }
}
