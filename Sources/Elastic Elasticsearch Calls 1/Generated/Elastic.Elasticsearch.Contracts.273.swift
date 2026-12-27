public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Ml.DataFrame {
    public struct Evaluate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame {
    public var evaluate: Elastic.Elasticsearch.Path.Ml.DataFrame.Evaluate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Evaluate {
    public func callAsFunction(
        evaluation: Elastic.Elasticsearch.MlDataframeEvaluationContainer,
        index: String,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.Reply.CallAsFunction {
        try await self.contract.ml.dataFrame.evaluate(ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.RequestValues.CallAsFunction(evaluation: evaluation, index: index, query: query))
    }
}
