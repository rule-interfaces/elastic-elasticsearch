public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import JSON

extension Elastic.Elasticsearch.Path.Security.User {
    public struct Password: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.User {
    public var password: Elastic.Elasticsearch.Path.Security.User.Password { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.User.Password {
    public func callAsFunction(
        refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2.Refresh? = nil,
        password: String? = nil,
        passwordHash: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.password(
            ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2(refresh: refresh),
            ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery(password: password, passwordHash: passwordHash)
        )
    }

    public func put(
        refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2.Refresh? = nil,
        password: String? = nil,
        passwordHash: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.password.put(
            ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2(refresh: refresh),
            ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery(password: password, passwordHash: passwordHash)
        )
    }
}
