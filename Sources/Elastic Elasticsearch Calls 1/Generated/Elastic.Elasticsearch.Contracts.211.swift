public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path.Inference {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Inference.Reply.GetInferenceId {
        try await self.contract.inference.get(inferenceId: self.inferenceId)
    }

    public func callAsFunction(
        input: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId.Input,
        timeout: String? = nil,
        query: String? = nil,
        inputType: String? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceResult {
        try await self.contract.inference(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId(input: input, query: query, inputType: inputType, taskSettings: taskSettings)
        )
    }

    public func replace(
        service: String,
        serviceSettings: JSON,
        timeout: String? = nil,
        chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo {
        try await self.contract.inference.replace(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceInferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceInferenceId(
                service: service,
                serviceSettings: serviceSettings,
                chunkingSettings: chunkingSettings,
                taskSettings: taskSettings
            )
        )
    }

    public func delete(dryRun: Bool? = nil, force: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDeleteInferenceEndpointResult {
        try await self.contract.inference.delete(inferenceId: self.inferenceId, ElasticElasticsearchContracts4.Inference.RequestValues.DeleteInferenceIdQuery(dryRun: dryRun, force: force))
    }
}
