public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public struct Categories: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public var categories: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Categories { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Categories {
    public func get(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdQuery2,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.GetJobIdQuery {
        try await self.contract.ml.anomalyDetectors.results.categories.get(jobId: self.jobId, query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.Create {
        try await self.contract.ml.anomalyDetectors.results.categories.create(jobId: self.jobId, query, request)
    }
}
