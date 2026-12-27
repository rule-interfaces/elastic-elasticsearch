public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Query {
    public struct User: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Query {
    public var user: Elastic.Elasticsearch.Path.Security.Query.User { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Query.User {
    public func get(
        _ query: ElasticElasticsearchContracts7.Security.Query.User.Request.GetQuery,
        _ request: ElasticElasticsearchContracts7.Security.Query.User.Request.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.User.Reply.Get {
        try await self.contract.security.query.user.get(query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts7.Security.Query.User.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts7.Security.Query.User.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.User.Reply.Create {
        try await self.contract.security.query.user.create(query, request)
    }
}
