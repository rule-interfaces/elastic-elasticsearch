public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Validate {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Validate {
    public var query: Elastic.Elasticsearch.Path.Validate.Query { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Validate.Query {
    public func get(
        allowNoIndices: Bool? = nil,
        allShards: Bool? = nil,
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2.DefaultOperator? = nil,
        df: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        explain: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        lenient: Bool? = nil,
        rewrite: Bool? = nil,
        q: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.GetQuery {
        try await self.contract.validate.query.get(
            ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2(
                allowNoIndices: allowNoIndices,
                allShards: allShards,
                analyzer: analyzer,
                analyzeWildcard: analyzeWildcard,
                defaultOperator: defaultOperator,
                df: df,
                expandWildcards: expandWildcards,
                explain: explain,
                ignoreUnavailable: ignoreUnavailable,
                lenient: lenient,
                rewrite: rewrite,
                q: q,
                routing: routing
            ),
            ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery(query: query)
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        allShards: Bool? = nil,
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2.DefaultOperator? = nil,
        df: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        explain: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        lenient: Bool? = nil,
        rewrite: Bool? = nil,
        q: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.CallAsFunctionQuery {
        try await self.contract.validate.query(
            ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2(
                allowNoIndices: allowNoIndices,
                allShards: allShards,
                analyzer: analyzer,
                analyzeWildcard: analyzeWildcard,
                defaultOperator: defaultOperator,
                df: df,
                expandWildcards: expandWildcards,
                explain: explain,
                ignoreUnavailable: ignoreUnavailable,
                lenient: lenient,
                rewrite: rewrite,
                q: q,
                routing: routing
            ),
            ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery(query: query)
        )
    }
}
