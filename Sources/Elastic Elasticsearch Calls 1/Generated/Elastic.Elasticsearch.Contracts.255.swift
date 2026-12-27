public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public struct Records: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public var records: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Records { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Records {
    public func get(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.GetQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Reply.Get {
        try await self.contract.ml.anomalyDetectors.results.records.get(jobId: self.jobId, query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Reply.Create {
        try await self.contract.ml.anomalyDetectors.results.records.create(jobId: self.jobId, query, request)
    }
}
