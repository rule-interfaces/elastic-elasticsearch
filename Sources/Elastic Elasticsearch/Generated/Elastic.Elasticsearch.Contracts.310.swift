public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_5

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
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        restTotalHitsAsInt: Bool? = nil,
        typedKeys: Bool? = nil,
        aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        size: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RollupSearch.Reply.Get {
        try await self.contract.rollupSearch.get(
            index: self.index,
            ElasticElasticsearchContracts6.RollupSearch.RequestValues.GetQuery(restTotalHitsAsInt: restTotalHitsAsInt, typedKeys: typedKeys),
            ElasticElasticsearchContracts6.RollupSearch.RequestValues.Get(aggregations: aggregations, query: query, size: size)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        restTotalHitsAsInt: Bool? = nil,
        typedKeys: Bool? = nil,
        aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        size: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RollupSearch.Reply.CallAsFunction {
        try await self.contract.rollupSearch(
            index: self.index,
            ElasticElasticsearchContracts6.RollupSearch.RequestValues.CallAsFunctionQuery(restTotalHitsAsInt: restTotalHitsAsInt, typedKeys: typedKeys),
            ElasticElasticsearchContracts6.RollupSearch.RequestValues.CallAsFunction(aggregations: aggregations, query: query, size: size)
        )
    }
}
