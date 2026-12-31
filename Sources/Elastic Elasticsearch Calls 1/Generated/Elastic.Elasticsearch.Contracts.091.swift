public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path {
    public struct Count: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var count: Elastic.Elasticsearch.Path.Count { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Count {
    public func get(
        allowNoIndices: Bool? = nil,
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.DefaultOperator? = nil,
        df: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        lenient: Bool? = nil,
        minScore: Double? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        stats: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.Stats? = nil,
        terminateAfter: Int64? = nil,
        q: String? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.GetQuery {
        try await self.contract.count.get(
            ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2(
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
            ElasticElasticsearchContracts2.Count.RequestValues.GetQuery(query: query)
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.DefaultOperator? = nil,
        df: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreThrottled: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        lenient: Bool? = nil,
        minScore: Double? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        stats: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.Stats? = nil,
        terminateAfter: Int64? = nil,
        q: String? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.CallAsFunctionQuery {
        try await self.contract.count(
            ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2(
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
            ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery(query: query)
        )
    }
}
