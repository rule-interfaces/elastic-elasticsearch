public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public struct OverallBuckets: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public var overallBuckets: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.OverallBuckets { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.OverallBuckets {
    public func get(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.GetQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Reply.Get {
        try await self.contract.ml.anomalyDetectors.results.overallBuckets.get(jobId: self.jobId, query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Reply.Create {
        try await self.contract.ml.anomalyDetectors.results.overallBuckets.create(jobId: self.jobId, query, request)
    }
}
