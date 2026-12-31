public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
public import JSON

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
        refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery.Refresh? = nil,
        enabled: Bool? = nil,
        metadata: [String: JSON]? = nil,
        roles: [String]? = nil,
        roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]? = nil,
        rules: Elastic.Elasticsearch.SecurityRoleMappingRule? = nil,
        runAs: [String]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Post {
        try await self.contract.security.roleMapping.post(
            name: self.name,
            ElasticElasticsearchContracts7.Security.RoleMapping.Request.PostQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.RoleMapping.Request.Post(enabled: enabled, metadata: metadata, roles: roles, roleTemplates: roleTemplates, rules: rules, runAs: runAs)
        )
    }

    public func replace(
        refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery.Refresh? = nil,
        enabled: Bool? = nil,
        metadata: [String: JSON]? = nil,
        roles: [String]? = nil,
        roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]? = nil,
        rules: Elastic.Elasticsearch.SecurityRoleMappingRule? = nil,
        runAs: [String]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Replace {
        try await self.contract.security.roleMapping.replace(
            name: self.name,
            ElasticElasticsearchContracts7.Security.RoleMapping.Request.ReplaceQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.RoleMapping.Request.Replace(enabled: enabled, metadata: metadata, roles: roles, roleTemplates: roleTemplates, rules: rules, runAs: runAs)
        )
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.RoleMapping.Reply.Delete {
        try await self.contract.security.roleMapping.delete(name: self.name, ElasticElasticsearchContracts7.Security.RoleMapping.Request.DeleteQuery(refresh: refresh))
    }
}
