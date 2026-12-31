import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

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
        input: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionInput,
        timeout: String? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDocumentExtractionInferenceResult {
        try await self.contract.inference.documentExtraction(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues.CallAsFunction(input: input, taskSettings: taskSettings)
        )
    }
}
