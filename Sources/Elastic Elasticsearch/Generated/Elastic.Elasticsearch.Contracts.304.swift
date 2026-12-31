public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item {
    public struct Msearch: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var msearch: Elastic.Elasticsearch.Path.Item.Msearch { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Msearch {
    public func get(
        _ query: ElasticElasticsearchContracts5.Msearch.RequestValues.GetIndexQuery,
        _ request: [Elastic.Elasticsearch.MsearchRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult {
        try await self.contract.msearch.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Msearch.RequestValues.CallAsFunctionIndexQuery,
        _ request: [Elastic.Elasticsearch.MsearchRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult {
        try await self.contract.msearch(index: self.index, query, request)
    }
}
