import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Inference.Decision {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let inferenceId: String
    }
}

extension Elastic.Elasticsearch.Path.Inference.Decision {
    public func callAsFunction(_ inferenceId: String) -> Elastic.Elasticsearch.Path.Inference.Decision.Item { .init(contract: contract, inferenceId: inferenceId) }
}

extension Elastic.Elasticsearch.Path.Inference.Decision.Item {
    public func callAsFunction(
        input: Elastic.Elasticsearch.InferenceDecisionDecisionInput,
        timeout: String? = nil,
        taskSettings: Elastic.Elasticsearch.InferenceDecisionDecisionTaskSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDecisionInferenceResult {
        try await self.contract.inference.decision(
            inferenceId: self.inferenceId,
            ElasticElasticsearchContracts4.Inference.Decision.RequestValues.CallAsFunctionQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.Decision.RequestValues.CallAsFunction(input: input, taskSettings: taskSettings)
        )
    }
}
