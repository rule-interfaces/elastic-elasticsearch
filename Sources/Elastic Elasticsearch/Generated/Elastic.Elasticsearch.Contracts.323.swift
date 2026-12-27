public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct RollupSearch: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var rollupSearch: Elastic.Elasticsearch.Path.Item.RollupSearch { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.RollupSearch {
    public func get(
        _ query: ElasticElasticsearchContracts6.RollupSearch.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts6.RollupSearch.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RollupSearch.Reply.Get {
        try await self.contract.rollupSearch.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts6.RollupSearch.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts6.RollupSearch.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RollupSearch.Reply.CallAsFunction {
        try await self.contract.rollupSearch(index: self.index, query, request)
    }
}
