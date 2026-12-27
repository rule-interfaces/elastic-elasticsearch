public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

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
        _ query: ElasticElasticsearchContracts7.Sql.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts7.Sql.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Reply.Get {
        try await self.contract.sql.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts7.Sql.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Reply.CallAsFunction {
        try await self.contract.sql(query, request)
    }
}
