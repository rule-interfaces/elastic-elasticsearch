public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Item {
    public struct TargetIndex: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let targetIndex: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public func targetIndex(_ targetIndex: String) -> Elastic.Elasticsearch.Path.Item.TargetIndex { .init(contract: contract, index: index, targetIndex: targetIndex) }
}

extension Elastic.Elasticsearch.Path.Item.TargetIndex {
    public func callAsFunction(
        fixedInterval: String,
        samplingMethod: ElasticElasticsearchContracts3.Downsample.RequestValues.CallAsFunction.SamplingMethod? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.downsample(
            index: self.index,
            targetIndex: self.targetIndex,
            ElasticElasticsearchContracts3.Downsample.RequestValues.CallAsFunction(fixedInterval: fixedInterval, samplingMethod: samplingMethod)
        )
    }
}
