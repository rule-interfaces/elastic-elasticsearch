public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct Msearch: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var msearch: Elastic.Elasticsearch.Path.Msearch { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Msearch {
    public func get(
        _ query: ElasticElasticsearchContracts5.Msearch.RequestValues.GetQuery,
        _ request: [Elastic.Elasticsearch.MsearchRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult {
        try await self.contract.msearch.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionQuery,
        _ request: [Elastic.Elasticsearch.MsearchRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult {
        try await self.contract.msearch(query, request)
    }
}
