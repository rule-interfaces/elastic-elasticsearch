public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Inference.DocumentExtraction {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.DocumentExtraction {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.DocumentExtraction.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.DocumentExtraction.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDocumentExtractionInferenceResult {
        try await self.contract.inference.documentExtraction(inferenceId: self.inferenceId, query, request)
    }
}
