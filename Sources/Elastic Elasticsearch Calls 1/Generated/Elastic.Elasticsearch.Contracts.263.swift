public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Ml {
    public struct Calendars: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var calendars: Elastic.Elasticsearch.Path.Ml.Calendars { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.Calendars {
    public func get(
        from: Int64? = nil,
        size: Int64? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.GetQuery {
        try await self.contract.ml.calendars.get(
            ElasticElasticsearchContracts5.Ml.Calendars.Request.GetQuery2(from: from, size: size),
            ElasticElasticsearchContracts5.Ml.Calendars.Request.GetQuery(page: page)
        )
    }

    public func create(
        from: Int64? = nil,
        size: Int64? = nil,
        page: Elastic.Elasticsearch.MlPage? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.Create {
        try await self.contract.ml.calendars.create(
            ElasticElasticsearchContracts5.Ml.Calendars.Request.CreateQuery(from: from, size: size),
            ElasticElasticsearchContracts5.Ml.Calendars.Request.Create(page: page)
        )
    }
}
