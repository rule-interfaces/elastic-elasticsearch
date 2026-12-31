public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Security {
    public struct ApiKey: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var apiKey: Elastic.Elasticsearch.Path.Security.ApiKey { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public func get(
        id: String? = nil,
        name: String? = nil,
        owner: Bool? = nil,
        realmName: String? = nil,
        username: String? = nil,
        withLimitedBy: Bool? = nil,
        activeOnly: Bool? = nil,
        withProfileUid: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.Get {
        try await self.contract.security.apiKey.get(
            ElasticElasticsearchContracts7.Security.ApiKey.Request.GetQuery(
                id: id,
                name: name,
                owner: owner,
                realmName: realmName,
                username: username,
                withLimitedBy: withLimitedBy,
                activeOnly: activeOnly,
                withProfileUid: withProfileUid
            )
        )
    }

    public func create(
        name: String,
        refresh: ElasticElasticsearchContracts7.Security.ApiKey.Request.CreateQuery.Refresh? = nil,
        expiration: Elastic.Elasticsearch.Duration? = nil,
        roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil,
        metadata: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.Create {
        try await self.contract.security.apiKey.create(
            ElasticElasticsearchContracts7.Security.ApiKey.Request.CreateQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.ApiKey.Request.Create(name: name, expiration: expiration, roleDescriptors: roleDescriptors, metadata: metadata)
        )
    }

    public func replace(
        name: String,
        refresh: ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery2.Refresh? = nil,
        expiration: Elastic.Elasticsearch.Duration? = nil,
        roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil,
        metadata: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.ReplaceQuery {
        try await self.contract.security.apiKey.replace(
            ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery2(refresh: refresh),
            ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceQuery(name: name, expiration: expiration, roleDescriptors: roleDescriptors, metadata: metadata)
        )
    }

    public func delete(
        id: String? = nil,
        ids: [String]? = nil,
        name: String? = nil,
        owner: Bool? = nil,
        realmName: String? = nil,
        username: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.Delete {
        try await self.contract.security.apiKey.delete(
            ElasticElasticsearchContracts7.Security.ApiKey.Request.Delete(id: id, ids: ids, name: name, owner: owner, realmName: realmName, username: username)
        )
    }
}
