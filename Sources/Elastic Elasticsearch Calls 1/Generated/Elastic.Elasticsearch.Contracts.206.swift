import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON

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
        query: Elastic.Elasticsearch.InferenceRerankRerankQuery,
        input: Elastic.Elasticsearch.InferenceRerankRerankInput,
        timeout: String? = nil,
        returnDocuments: Bool? = nil,
        topN: Int64? = nil,
        taskSettings: JSON? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceRerankedInferenceResult {
        try await self.contract.inference.rerank(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.Rerank.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.Rerank.RequestValues.CallAsFunction(query: query, input: input, returnDocuments: returnDocuments, topN: topN, taskSettings: taskSettings)
        )
    }
}
