public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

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
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceResult {
        try await self.contract.inference(inferenceId: self.inferenceId, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceInferenceIdQuery,
        _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceInferenceId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo {
        try await self.contract.inference.replace(inferenceId: self.inferenceId, query, request)
    }

    public func delete(dryRun: Bool? = nil, force: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDeleteInferenceEndpointResult {
        try await self.contract.inference.delete(inferenceId: self.inferenceId, ElasticElasticsearchContracts4.Inference.RequestValues.DeleteInferenceIdQuery(dryRun: dryRun, force: force))
    }
}
