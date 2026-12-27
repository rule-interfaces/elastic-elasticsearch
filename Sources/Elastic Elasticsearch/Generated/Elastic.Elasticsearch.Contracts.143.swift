public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Sql {
    public struct Translate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Sql {
    public var translate: Elastic.Elasticsearch.Path.Sql.Translate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Sql.Translate {
    public func get(
        query: String,
        fetchSize: Int64? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        timeZone: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Translate.Reply.Get {
        try await self.contract.sql.translate.get(ElasticElasticsearchContracts7.Sql.Translate.RequestValues.Get(query: query, fetchSize: fetchSize, filter: filter, timeZone: timeZone))
    }

    public func callAsFunction(
        query: String,
        fetchSize: Int64? = nil,
        filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        timeZone: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Translate.Reply.CallAsFunction {
        try await self.contract.sql.translate(ElasticElasticsearchContracts7.Sql.Translate.RequestValues.CallAsFunction(query: query, fetchSize: fetchSize, filter: filter, timeZone: timeZone))
    }
}
