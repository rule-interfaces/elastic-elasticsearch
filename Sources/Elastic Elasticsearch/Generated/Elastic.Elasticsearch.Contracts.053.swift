public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
public import JSON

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
        refresh: ElasticElasticsearchContracts7.Security.Role.Request.PostQuery.Refresh? = nil,
        applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]? = nil,
        cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
        global: [String: JSON]? = nil,
        indices: [Elastic.Elasticsearch.SecurityIndicesPrivileges]? = nil,
        remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]? = nil,
        remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]? = nil,
        metadata: [String: JSON]? = nil,
        runAs: [String]? = nil,
        description: String? = nil,
        transientMetadata: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Post {
        try await self.contract.security.role.post(
            name: self.name,
            ElasticElasticsearchContracts7.Security.Role.Request.PostQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.Role.Request.Post(
                applications: applications,
                cluster: cluster,
                global: global,
                indices: indices,
                remoteIndices: remoteIndices,
                remoteCluster: remoteCluster,
                metadata: metadata,
                runAs: runAs,
                description: description,
                transientMetadata: transientMetadata
            )
        )
    }

    public func replace(
        refresh: ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery.Refresh? = nil,
        applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]? = nil,
        cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
        global: [String: JSON]? = nil,
        indices: [Elastic.Elasticsearch.SecurityIndicesPrivileges]? = nil,
        remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]? = nil,
        remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]? = nil,
        metadata: [String: JSON]? = nil,
        runAs: [String]? = nil,
        description: String? = nil,
        transientMetadata: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.Replace {
        try await self.contract.security.role.replace(
            name: self.name,
            ElasticElasticsearchContracts7.Security.Role.Request.ReplaceQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.Role.Request.Replace(
                applications: applications,
                cluster: cluster,
                global: global,
                indices: indices,
                remoteIndices: remoteIndices,
                remoteCluster: remoteCluster,
                metadata: metadata,
                runAs: runAs,
                description: description,
                transientMetadata: transientMetadata
            )
        )
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Role.Reply.DeleteName {
        try await self.contract.security.role.delete(name: self.name, ElasticElasticsearchContracts7.Security.Role.Request.DeleteNameQuery(refresh: refresh))
    }
}
