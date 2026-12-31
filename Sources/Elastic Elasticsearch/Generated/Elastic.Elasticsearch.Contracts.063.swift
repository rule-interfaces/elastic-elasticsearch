public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch.Path.Security.User {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let username: String
    }
}

extension Elastic.Elasticsearch.Path.Security.User {
    public func callAsFunction(_ username: String) -> Elastic.Elasticsearch.Path.Security.User.Item { .init(contract: contract, username: username) }
}

extension Elastic.Elasticsearch.Path.Security.User.Item {
    public func get(withProfileUid: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityUser] {
        try await self.contract.security.user.get(username: self.username, ElasticElasticsearchContracts7.Security.User.Request.GetUsernameQuery(withProfileUid: withProfileUid))
    }

    public func post(
        refresh: ElasticElasticsearchContracts7.Security.User.Request.PostQuery.Refresh? = nil,
        username: String? = nil,
        email: ElasticElasticsearchContracts7.Security.User.Request.Post.Email? = nil,
        fullName: ElasticElasticsearchContracts7.Security.User.Request.Post.FullName? = nil,
        metadata: [String: JSON]? = nil,
        password: String? = nil,
        passwordHash: String? = nil,
        roles: [String]? = nil,
        enabled: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Post {
        try await self.contract.security.user.post(
            username: self.username,
            ElasticElasticsearchContracts7.Security.User.Request.PostQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.User.Request.Post(
                username: username,
                email: email,
                fullName: fullName,
                metadata: metadata,
                password: password,
                passwordHash: passwordHash,
                roles: roles,
                enabled: enabled
            )
        )
    }

    public func replace(
        refresh: ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery.Refresh? = nil,
        username: String? = nil,
        email: ElasticElasticsearchContracts7.Security.User.Request.Replace.Email? = nil,
        fullName: ElasticElasticsearchContracts7.Security.User.Request.Replace.FullName? = nil,
        metadata: [String: JSON]? = nil,
        password: String? = nil,
        passwordHash: String? = nil,
        roles: [String]? = nil,
        enabled: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Replace {
        try await self.contract.security.user.replace(
            username: self.username,
            ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.User.Request.Replace(
                username: username,
                email: email,
                fullName: fullName,
                metadata: metadata,
                password: password,
                passwordHash: passwordHash,
                roles: roles,
                enabled: enabled
            )
        )
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Delete {
        try await self.contract.security.user.delete(username: self.username, ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery(refresh: refresh))
    }
}
