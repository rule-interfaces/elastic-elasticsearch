public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Oidc {
    public struct Prepare: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Oidc {
    public var prepare: Elastic.Elasticsearch.Path.Security.Oidc.Prepare { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Oidc.Prepare {
    public func callAsFunction(
        iss: String? = nil,
        loginHint: String? = nil,
        nonce: String? = nil,
        realm: String? = nil,
        state: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oidc.Prepare.Reply.CallAsFunction {
        try await self.contract.security.oidc.prepare(
            ElasticElasticsearchContracts7.Security.Oidc.Prepare.RequestValues.CallAsFunction(iss: iss, loginHint: loginHint, nonce: nonce, realm: realm, state: state)
        )
    }
}
