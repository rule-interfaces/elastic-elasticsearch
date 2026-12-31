public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Item {
    public struct Count: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var count: Elastic.Elasticsearch.Path.Item.Count { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Count {
    public func get(
        allowNoIndices: Bool? = nil,
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.DefaultOperator? = nil,
        df: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        lenient: Bool? = nil,
        minScore: Double? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        stats: ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.Stats? = nil,
        terminateAfter: Int64? = nil,
        q: String? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.GetIndex {
        try await self.contract.count.get(
            index: self.index,
            ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                analyzer: analyzer,
                analyzeWildcard: analyzeWildcard,
                defaultOperator: defaultOperator,
                df: df,
                expandWildcards: expandWildcards,
                ignoreThrottled: ignoreThrottled,
                ignoreUnavailable: ignoreUnavailable,
                lenient: lenient,
                minScore: minScore,
                preference: preference,
                routing: routing,
                stats: stats,
                terminateAfter: terminateAfter,
                q: q
            ),
            ElasticElasticsearchContracts2.Count.RequestValues.GetIndex(query: query)
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.DefaultOperator? = nil,
        df: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        lenient: Bool? = nil,
        minScore: Double? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        stats: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.Stats? = nil,
        terminateAfter: Int64? = nil,
        q: String? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.CallAsFunctionIndex {
        try await self.contract.count(
            index: self.index,
            ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery(
                allowNoIndices: allowNoIndices,
                analyzer: analyzer,
                analyzeWildcard: analyzeWildcard,
                defaultOperator: defaultOperator,
                df: df,
                expandWildcards: expandWildcards,
                ignoreThrottled: ignoreThrottled,
                ignoreUnavailable: ignoreUnavailable,
                lenient: lenient,
                minScore: minScore,
                preference: preference,
                routing: routing,
                stats: stats,
                terminateAfter: terminateAfter,
                q: q
            ),
            ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndex(query: query)
        )
    }
}
