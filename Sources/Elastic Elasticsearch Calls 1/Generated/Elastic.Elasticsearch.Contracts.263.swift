public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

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
        _ query: ElasticElasticsearchContracts5.Ml.Calendars.Request.GetQuery2,
        _ request: ElasticElasticsearchContracts5.Ml.Calendars.Request.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.GetQuery {
        try await self.contract.ml.calendars.get(query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts5.Ml.Calendars.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.Calendars.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Calendars.Reply.Create {
        try await self.contract.ml.calendars.create(query, request)
    }
}
