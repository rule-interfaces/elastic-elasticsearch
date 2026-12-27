public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.RoleMapping {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Security.RoleMapping {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Security.RoleMapping.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Security.RoleMapping.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityRoleMapping] { try await self.contract.security.roleMapping.get(name: self.name) }

    public func post(
        _ query: ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery,
        _ request: ElasticElasticsearchContracts7.Security.RoleMapping.Request.Post
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Post {
        try await self.contract.security.roleMapping.post(name: self.name, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts7.Security.RoleMapping.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Replace {
        try await self.contract.security.roleMapping.replace(name: self.name, query, request)
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Delete {
        try await self.contract.security.roleMapping.delete(name: self.name, ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery(refresh: refresh))
    }
}
