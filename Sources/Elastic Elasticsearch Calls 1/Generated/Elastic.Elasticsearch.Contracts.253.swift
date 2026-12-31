public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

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
        desc: Bool? = nil,
        end: Elastic.Elasticsearch.DateTimeForm? = nil,
        excludeInterim: Bool? = nil,
        influencerScore: Double? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        sort: String? = nil,
        start: Elastic.Elasticsearch.DateTimeForm? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Reply.Get {
        try await self.contract.ml.anomalyDetectors.results.influencers.get(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.GetQuery(
                desc: desc,
                end: end,
                excludeInterim: excludeInterim,
                influencerScore: influencerScore,
                from: from,
                size: size,
                sort: sort,
                start: start
            ),
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.Get(page: page)
        )
    }

    public func create(
        desc: Bool? = nil,
        end: Elastic.Elasticsearch.DateTimeForm? = nil,
        excludeInterim: Bool? = nil,
        influencerScore: Double? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        sort: String? = nil,
        start: Elastic.Elasticsearch.DateTimeForm? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Reply.Create {
        try await self.contract.ml.anomalyDetectors.results.influencers.create(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.CreateQuery(
                desc: desc,
                end: end,
                excludeInterim: excludeInterim,
                influencerScore: influencerScore,
                from: from,
                size: size,
                sort: sort,
                start: start
            ),
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.Create(page: page)
        )
    }
}
