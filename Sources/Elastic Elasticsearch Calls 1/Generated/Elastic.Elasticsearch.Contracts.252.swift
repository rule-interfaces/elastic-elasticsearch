public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_2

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
        from: Int64? = nil,
        partitionFieldValue: String? = nil,
        size: Int64? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.GetJobIdQuery {
        try await self.contract.ml.anomalyDetectors.results.categories.get(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdQuery2(from: from, partitionFieldValue: partitionFieldValue, size: size),
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdQuery(page: page)
        )
    }

    public func create(
        from: Int64? = nil,
        partitionFieldValue: String? = nil,
        size: Int64? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.Create {
        try await self.contract.ml.anomalyDetectors.results.categories.create(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.CreateQuery(from: from, partitionFieldValue: partitionFieldValue, size: size),
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.Create(page: page)
        )
    }
}
