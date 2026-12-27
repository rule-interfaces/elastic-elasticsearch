public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public struct Timestamp: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
        package let timestamp: Elastic.Elasticsearch.DateTimeForm
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public func timestamp(_ timestamp: Elastic.Elasticsearch.DateTimeForm) -> Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Timestamp {
        .init(contract: contract, jobId: jobId, timestamp: timestamp)
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Timestamp {
    public func get(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdTimestampQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdTimestamp
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply.GetJobIdTimestamp {
        try await self.contract.ml.anomalyDetectors.results.buckets.get(jobId: self.jobId, timestamp: self.timestamp, query, request)
    }

    public func update(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.UpdateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.Update
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply.Update {
        try await self.contract.ml.anomalyDetectors.results.buckets.update(jobId: self.jobId, timestamp: self.timestamp, query, request)
    }
}
