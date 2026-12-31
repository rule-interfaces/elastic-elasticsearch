public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct AsyncSearch: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var asyncSearch: Elastic.Elasticsearch.Path.AsyncSearch { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.AsyncSearch {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.AsyncSearch.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts1.AsyncSearch.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AsyncSearchAsyncSearchDocumentResponseBase {
        try await self.contract.asyncSearch(query, request)
    }
}
