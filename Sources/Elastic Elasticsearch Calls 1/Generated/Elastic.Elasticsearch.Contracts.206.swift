public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Inference.Rerank {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.Rerank {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.Rerank.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.Rerank.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Inference.Rerank.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts4.Inference.Rerank.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceRerankedInferenceResult {
        try await self.contract.inference.rerank(inferenceId: self.inferenceId, query, request)
    }
}
