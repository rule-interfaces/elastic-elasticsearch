public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_6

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
        roles: [String: Elastic.Elasticsearch.SecurityRoleDescriptor],
        refresh: ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Create {
        try await self.contract.security.role.create(
            ElasticElasticsearchContracts7.Security.Role.Request.CreateQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.Role.Request.Create(roles: roles)
        )
    }

    public func delete(
        names: [String],
        refresh: ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.DeleteQuery {
        try await self.contract.security.role.delete(
            ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery2(refresh: refresh),
            ElasticElasticsearchContracts7.Security.Role.Request.DeleteQuery(names: names)
        )
    }
}
