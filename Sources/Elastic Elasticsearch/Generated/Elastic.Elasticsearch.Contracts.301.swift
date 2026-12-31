public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Item.Validate {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Validate {
    public var query: Elastic.Elasticsearch.Path.Item.Validate.Query { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Validate.Query {
    public func get(
        allowNoIndices: Bool? = nil,
        allShards: Bool? = nil,
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery.DefaultOperator? = nil,
        df: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        explain: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        lenient: Bool? = nil,
        rewrite: Bool? = nil,
        q: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.GetIndex {
        try await self.contract.validate.query.get(
            index: self.index,
            ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery(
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
            ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndex(query: query)
        )
    }

    public func callAsFunction(
        allowNoIndices: Bool? = nil,
        allShards: Bool? = nil,
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery.DefaultOperator? = nil,
        df: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        explain: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        lenient: Bool? = nil,
        rewrite: Bool? = nil,
        q: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.CallAsFunctionIndex {
        try await self.contract.validate.query(
            index: self.index,
            ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery(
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
            ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndex(query: query)
        )
    }
}
