public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Oauth2 {
    public struct Token: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Oauth2 {
    public var token: Elastic.Elasticsearch.Path.Security.Oauth2.Token { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Oauth2.Token {
    public func create(
        grantType: ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Create.GrantType? = nil,
        scope: String? = nil,
        password: String? = nil,
        kerberosTicket: String? = nil,
        refreshToken: String? = nil,
        serviceAccountToken: String? = nil,
        username: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oauth2.Token.Reply.Create {
        try await self.contract.security.oauth2.token.create(
            ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Create(
                grantType: grantType,
                scope: scope,
                password: password,
                kerberosTicket: kerberosTicket,
                refreshToken: refreshToken,
                serviceAccountToken: serviceAccountToken,
                username: username
            )
        )
    }

    public func delete(
        token: String? = nil,
        refreshToken: String? = nil,
        realmName: String? = nil,
        username: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oauth2.Token.Reply.Delete {
        try await self.contract.security.oauth2.token.delete(
            ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Delete(token: token, refreshToken: refreshToken, realmName: realmName, username: username)
        )
    }
}
