public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Query {
    public struct ApiKey: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Query {
    public var apiKey: Elastic.Elasticsearch.Path.Security.Query.ApiKey { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Query.ApiKey {
    public func get(
        _ query: ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.GetQuery,
        _ request: ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.ApiKey.Reply.Get {
        try await self.contract.security.query.apiKey.get(query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.ApiKey.Reply.Create {
        try await self.contract.security.query.apiKey.create(query, request)
    }
}
