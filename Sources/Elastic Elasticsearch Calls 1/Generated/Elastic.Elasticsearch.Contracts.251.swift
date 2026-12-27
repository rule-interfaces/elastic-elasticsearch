public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public struct Buckets: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public var buckets: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Buckets { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Buckets {
    public func get(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdQuery2,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply.GetJobIdQuery {
        try await self.contract.ml.anomalyDetectors.results.buckets.get(jobId: self.jobId, query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply.Create {
        try await self.contract.ml.anomalyDetectors.results.buckets.create(jobId: self.jobId, query, request)
    }
}
