public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item {
    public struct Search: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var search: Elastic.Elasticsearch.Path.Item.Search { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Search {
    public func get(
        _ query: ElasticElasticsearchContracts1.Search.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts1.Search.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.search.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts1.Search.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchResponseBody {
        try await self.contract.search(index: self.index, query, request)
    }
}
