public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Query {
    public struct Async: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Query {
    public var async: Elastic.Elasticsearch.Path.Query.Async { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Query.Async {
    public func callAsFunction(
        query: String,
        allowPartialResults: Bool? = nil,
        delimiter: String? = nil,
        dropNullColumns: Bool? = nil,
        format: ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery.Format? = nil,
        columnar: Bool? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        timeZone: String? = nil,
        locale: String? = nil,
        params: Elastic.Elasticsearch.EsqlESQLParams? = nil,
        profile: Bool? = nil,
        tables: [String: [String: Elastic.Elasticsearch.EsqlTableValuesContainer]]? = nil,
        includeCcsMetadata: Bool? = nil,
        includeExecutionMetadata: Bool? = nil,
        waitForCompletionTimeout: Elastic.Elasticsearch.Duration? = nil,
        keepAlive: Elastic.Elasticsearch.Duration? = nil,
        keepOnCompletion: Bool? = nil,
        settings: Elastic.Elasticsearch.EsqlEsqlQuerySettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlAsyncEsqlResult {
        try await self.contract.query.async(
            ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery(
                allowPartialResults: allowPartialResults,
                delimiter: delimiter,
                dropNullColumns: dropNullColumns,
                format: format
            ),
            ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunction(
                query: query,
                columnar: columnar,
                filter: filter,
                timeZone: timeZone,
                locale: locale,
                params: params,
                profile: profile,
                tables: tables,
                includeCcsMetadata: includeCcsMetadata,
                includeExecutionMetadata: includeExecutionMetadata,
                waitForCompletionTimeout: waitForCompletionTimeout,
                keepAlive: keepAlive,
                keepOnCompletion: keepOnCompletion,
                settings: settings
            )
        )
    }
}
