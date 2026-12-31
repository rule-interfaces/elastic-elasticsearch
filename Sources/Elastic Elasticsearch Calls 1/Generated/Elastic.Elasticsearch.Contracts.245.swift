public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors {
    public struct EstimateModelMemory: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors {
    public var estimateModelMemory: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.EstimateModelMemory { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.EstimateModelMemory {
    public func callAsFunction(
        analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig? = nil,
        maxBucketCardinality: [String: Int64]? = nil,
        overallCardinality: [String: Int64]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.Reply.CallAsFunction {
        try await self.contract.ml.anomalyDetectors.estimateModelMemory(
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.RequestValues.CallAsFunction(
                analysisConfig: analysisConfig,
                maxBucketCardinality: maxBucketCardinality,
                overallCardinality: overallCardinality
            )
        )
    }
}
