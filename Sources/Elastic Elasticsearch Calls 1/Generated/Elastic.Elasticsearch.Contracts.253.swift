public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public struct Influencers: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public var influencers: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Influencers { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Influencers {
    public func get(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.GetQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Reply.Get {
        try await self.contract.ml.anomalyDetectors.results.influencers.get(jobId: self.jobId, query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Reply.Create {
        try await self.contract.ml.anomalyDetectors.results.influencers.create(jobId: self.jobId, query, request)
    }
}
