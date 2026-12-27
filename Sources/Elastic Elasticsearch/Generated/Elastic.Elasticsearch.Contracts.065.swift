public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Role {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Security.Role {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Security.Role.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Security.Role.Item {
    public func clearCache() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.ClearCache {
        try await self.contract.security.role.clearCache(name: self.name)
    }

    public func get(includeImplicit: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetRoleRole] {
        try await self.contract.security.role.get(name: self.name, ElasticElasticsearchContracts7.Security.Role.Request.GetNameQuery(includeImplicit: includeImplicit))
    }

    public func post(
        _ query: ElasticElasticsearchContracts7.Security.Role.Request.PostQuery,
        _ request: ElasticElasticsearchContracts7.Security.Role.Request.Post
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Post {
        try await self.contract.security.role.post(name: self.name, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts7.Security.Role.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Replace {
        try await self.contract.security.role.replace(name: self.name, query, request)
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.DeleteName {
        try await self.contract.security.role.delete(name: self.name, ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery(refresh: refresh))
    }
}
