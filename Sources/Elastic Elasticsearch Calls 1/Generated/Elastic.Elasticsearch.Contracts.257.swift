public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public struct Category: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
        package let categoryId: Int64
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results {
    public func category(_ categoryId: Int64) -> Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Category { .init(contract: contract, jobId: jobId, categoryId: categoryId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results.Category {
    public func get(
        from: Int64? = nil,
        partitionFieldValue: String? = nil,
        size: Int64? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.GetJobIdCategoryId {
        try await self.contract.ml.anomalyDetectors.results.categories.get(
            jobId: self.jobId,
            categoryId: self.categoryId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdCategoryIdQuery(from: from, partitionFieldValue: partitionFieldValue, size: size),
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdCategoryId(page: page)
        )
    }

    public func update(
        from: Int64? = nil,
        partitionFieldValue: String? = nil,
        size: Int64? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.Update {
        try await self.contract.ml.anomalyDetectors.results.categories.update(
            jobId: self.jobId,
            categoryId: self.categoryId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.UpdateQuery(from: from, partitionFieldValue: partitionFieldValue, size: size),
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.Update(page: page)
        )
    }
}
