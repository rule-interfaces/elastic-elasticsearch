public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Search {
    public struct Scroll: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Search {
    public var scroll: Elastic.Elasticsearch.Path.Search.Scroll { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Search.Scroll {
    public func get(
        _ query: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.search.scroll.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.search.scroll(query, request)
    }

    public func delete(scrollId: Elastic.Elasticsearch.ScrollIds? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Scroll.Reply.DeleteRequest {
        try await self.contract.search.scroll.delete(ElasticElasticsearchContracts1.Search.Scroll.RequestValues.DeleteRequest(scrollId: scrollId))
    }
}
