public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Application.SearchApplication.Item {
    public struct Search: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Application.SearchApplication.Item {
    public var search: Elastic.Elasticsearch.Path.Application.SearchApplication.Item.Search { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Application.SearchApplication.Item.Search {
    public func get(
        _ query: ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.application.searchApplication.search.get(name: self.name, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts6.Application.SearchApplication.Search.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.application.searchApplication.search(name: self.name, query, request)
    }
}
