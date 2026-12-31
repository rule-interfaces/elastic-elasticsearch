public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON

extension Elastic.Elasticsearch.Path {
    public struct Sql: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var sql: Elastic.Elasticsearch.Path.Sql { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Sql {
    public func get(
        format: ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery.Format? = nil,
        allowPartialSearchResults: Bool? = nil,
        catalog: String? = nil,
        columnar: Bool? = nil,
        cursor: String? = nil,
        fetchSize: Int64? = nil,
        fieldMultiValueLeniency: Bool? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        indexUsingFrozen: Bool? = nil,
        keepAlive: Elastic.Elasticsearch.Duration? = nil,
        keepOnCompletion: Bool? = nil,
        pageTimeout: Elastic.Elasticsearch.Duration? = nil,
        params: [JSON]? = nil,
        query: String? = nil,
        requestTimeout: Elastic.Elasticsearch.Duration? = nil,
        runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
        timeZone: String? = nil,
        waitForCompletionTimeout: Elastic.Elasticsearch.Duration? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Reply.Get {
        try await self.contract.sql.get(
            ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery(format: format),
            ElasticElasticsearchContracts7.Sql.RequestValues.Get(
                allowPartialSearchResults: allowPartialSearchResults,
                catalog: catalog,
                columnar: columnar,
                cursor: cursor,
                fetchSize: fetchSize,
                fieldMultiValueLeniency: fieldMultiValueLeniency,
                filter: filter,
                indexUsingFrozen: indexUsingFrozen,
                keepAlive: keepAlive,
                keepOnCompletion: keepOnCompletion,
                pageTimeout: pageTimeout,
                params: params,
                query: query,
                requestTimeout: requestTimeout,
                runtimeMappings: runtimeMappings,
                timeZone: timeZone,
                waitForCompletionTimeout: waitForCompletionTimeout
            )
        )
    }

    public func callAsFunction(
        format: ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery.Format? = nil,
        allowPartialSearchResults: Bool? = nil,
        catalog: String? = nil,
        columnar: Bool? = nil,
        cursor: String? = nil,
        fetchSize: Int64? = nil,
        fieldMultiValueLeniency: Bool? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        indexUsingFrozen: Bool? = nil,
        keepAlive: Elastic.Elasticsearch.Duration? = nil,
        keepOnCompletion: Bool? = nil,
        pageTimeout: Elastic.Elasticsearch.Duration? = nil,
        params: [JSON]? = nil,
        query: String? = nil,
        requestTimeout: Elastic.Elasticsearch.Duration? = nil,
        runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
        timeZone: String? = nil,
        waitForCompletionTimeout: Elastic.Elasticsearch.Duration? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Reply.CallAsFunction {
        try await self.contract.sql(
            ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery(format: format),
            ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunction(
                allowPartialSearchResults: allowPartialSearchResults,
                catalog: catalog,
                columnar: columnar,
                cursor: cursor,
                fetchSize: fetchSize,
                fieldMultiValueLeniency: fieldMultiValueLeniency,
                filter: filter,
                indexUsingFrozen: indexUsingFrozen,
                keepAlive: keepAlive,
                keepOnCompletion: keepOnCompletion,
                pageTimeout: pageTimeout,
                params: params,
                query: query,
                requestTimeout: requestTimeout,
                runtimeMappings: runtimeMappings,
                timeZone: timeZone,
                waitForCompletionTimeout: waitForCompletionTimeout
            )
        )
    }
}
