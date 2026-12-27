public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Saml {
    public struct Prepare: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Saml {
    public var prepare: Elastic.Elasticsearch.Path.Security.Saml.Prepare { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Saml.Prepare {
    public func callAsFunction(
        acs: String? = nil,
        realm: String? = nil,
        relayState: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Saml.Prepare.Reply.CallAsFunction {
        try await self.contract.security.saml.prepare(ElasticElasticsearchContracts7.Security.Saml.Prepare.RequestValues.CallAsFunction(acs: acs, realm: realm, relayState: relayState))
    }
}
