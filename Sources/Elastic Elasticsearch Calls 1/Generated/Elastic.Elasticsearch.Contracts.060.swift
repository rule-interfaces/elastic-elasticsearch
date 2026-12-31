public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct Search: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var search: Elastic.Elasticsearch.Path.Search { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Search {
    public func get(
        _ query: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts1.Search.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.search.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.search(query, request)
    }
}
