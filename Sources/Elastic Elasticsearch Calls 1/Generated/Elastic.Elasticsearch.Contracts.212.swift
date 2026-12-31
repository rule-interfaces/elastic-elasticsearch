import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path.Inference.Item {
    public struct Update: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.Item {
    public var update: Elastic.Elasticsearch.Path.Inference.Item.Update { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.Item.Update {
    public func replace(
        service: String,
        serviceSettings: JSON,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo {
        try await self.contract.inference.update.replace(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceInferenceId(
                service: service,
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }
}
