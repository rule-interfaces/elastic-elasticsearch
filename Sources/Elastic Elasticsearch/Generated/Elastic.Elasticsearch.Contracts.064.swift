public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import JSON

extension Elastic.Elasticsearch.Path.Security.User.Item {
    public struct Password: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let username: String
    }
}

extension Elastic.Elasticsearch.Path.Security.User.Item {
    public var password: Elastic.Elasticsearch.Path.Security.User.Item.Password { .init(contract: contract, username: username) }
}

extension Elastic.Elasticsearch.Path.Security.User.Item.Password {
    public func callAsFunction(
        refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery.Refresh? = nil,
        password: String? = nil,
        passwordHash: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.password(
            username: self.username,
            ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsername(password: password, passwordHash: passwordHash)
        )
    }

    public func put(
        refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery.Refresh? = nil,
        password: String? = nil,
        passwordHash: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.password.put(
            username: self.username,
            ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsername(password: password, passwordHash: passwordHash)
        )
    }
}
