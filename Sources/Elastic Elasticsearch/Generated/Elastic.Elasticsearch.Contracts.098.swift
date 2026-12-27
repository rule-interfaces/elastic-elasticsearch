public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Oidc {
    public struct Authenticate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Oidc {
    public var authenticate: Elastic.Elasticsearch.Path.Security.Oidc.Authenticate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Oidc.Authenticate {
    public func callAsFunction(
        nonce: String,
        redirectUri: String,
        state: String,
        realm: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oidc.Authenticate.Reply.CallAsFunction {
        try await self.contract.security.oidc.authenticate(
            ElasticElasticsearchContracts7.Security.Oidc.Authenticate.RequestValues.CallAsFunction(nonce: nonce, redirectUri: redirectUri, state: state, realm: realm)
        )
    }
}
