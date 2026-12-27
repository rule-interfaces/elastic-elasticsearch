import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ilm {
    public struct Index: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Ilm {
    public func index(_ index: String) -> Elastic.Elasticsearch.Path.Ilm.Index { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Ilm.Index {
    public func callAsFunction(
        currentStep: Elastic.Elasticsearch.IlmMoveToStepStepKey,
        nextStep: Elastic.Elasticsearch.IlmMoveToStepStepKey
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ilm.move(index: self.index, ElasticElasticsearchContracts2.Ilm.Move.RequestValues.CallAsFunction(currentStep: currentStep, nextStep: nextStep))
    }
}
