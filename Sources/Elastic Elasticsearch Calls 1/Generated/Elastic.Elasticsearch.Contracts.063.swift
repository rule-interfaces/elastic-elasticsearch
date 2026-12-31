public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Search {
    public struct ScrollStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let scrollId: String
    }
}

extension Elastic.Elasticsearch.Path.Search {
    public func scroll(_ scrollId: String) -> Elastic.Elasticsearch.Path.Search.ScrollStep { .init(contract: contract, scrollId: scrollId) }
}

extension Elastic.Elasticsearch.Path.Search.ScrollStep {
    public func get(
        _ query: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetScrollIdQuery,
        _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.GetScrollId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.search.scroll.get(scrollId: self.scrollId, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionScrollIdQuery,
        _ request: ElasticElasticsearchContracts1.Search.Scroll.RequestValues.CallAsFunctionScrollId
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.search.scroll(scrollId: self.scrollId, query, request)
    }

    public func delete(scrollId: Elastic.Elasticsearch.ScrollIds? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Scroll.Reply.DeleteScrollId {
        try await self.contract.search.scroll.delete(scrollId: self.scrollId, ElasticElasticsearchContracts1.Search.Scroll.RequestValues.DeleteScrollId(scrollId: scrollId))
    }
}
