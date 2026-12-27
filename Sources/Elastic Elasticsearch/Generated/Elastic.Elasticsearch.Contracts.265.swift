public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item.Eql {
    public struct Search: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Eql {
    public var search: Elastic.Elasticsearch.Path.Item.Eql.Search { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Eql.Search {
    public func get(
        _ query: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts2.Eql.Search.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EqlEqlSearchResponseBase {
        try await self.contract.eql.search.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts2.Eql.Search.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EqlEqlSearchResponseBase {
        try await self.contract.eql.search(index: self.index, query, request)
    }
}
