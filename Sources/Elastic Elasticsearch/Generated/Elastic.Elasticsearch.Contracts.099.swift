public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Oidc {
    public struct Logout: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Oidc {
    public var logout: Elastic.Elasticsearch.Path.Security.Oidc.Logout { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Oidc.Logout {
    public func callAsFunction(token: String, refreshToken: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oidc.Logout.Reply.CallAsFunction {
        try await self.contract.security.oidc.logout(ElasticElasticsearchContracts7.Security.Oidc.Logout.RequestValues.CallAsFunction(token: token, refreshToken: refreshToken))
    }
}
