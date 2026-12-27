public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct Role: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var role: Elastic.Elasticsearch.Path.Security.Role { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Role {
    public func get(includeImplicit: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetRoleRole] {
        try await self.contract.security.role.get(ElasticElasticsearchContracts7.Security.Role.Request.GetQuery(includeImplicit: includeImplicit))
    }

    public func create(
        _ query: ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts7.Security.Role.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Create {
        try await self.contract.security.role.create(query, request)
    }

    public func delete(
        _ query: ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2,
        _ request: ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.DeleteQuery {
        try await self.contract.security.role.delete(query, request)
    }
}
