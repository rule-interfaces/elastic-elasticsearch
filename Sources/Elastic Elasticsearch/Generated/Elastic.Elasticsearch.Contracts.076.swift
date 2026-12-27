public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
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
        _ query: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery,
        _ request: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsername
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.password(username: self.username, query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery,
        _ request: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsername
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.password.put(username: self.username, query, request)
    }
}
