public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var query: Elastic.Elasticsearch.Path.Query { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Query {
    public func callAsFunction(
        query: String,
        format: ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery.Format? = nil,
        delimiter: String? = nil,
        dropNullColumns: Bool? = nil,
        allowPartialResults: Bool? = nil,
        columnar: Bool? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        timeZone: String? = nil,
        locale: String? = nil,
        params: Elastic.Elasticsearch.EsqlESQLParams? = nil,
        profile: Bool? = nil,
        tables: [String: [String: Elastic.Elasticsearch.EsqlTableValuesContainer]]? = nil,
        includeCcsMetadata: Bool? = nil,
        includeExecutionMetadata: Bool? = nil,
        settings: Elastic.Elasticsearch.EsqlEsqlQuerySettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlEsqlResult {
        try await self.contract.query(
            ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery(format: format, delimiter: delimiter, dropNullColumns: dropNullColumns, allowPartialResults: allowPartialResults),
            ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunction(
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
                settings: settings
            )
        )
    }
}
