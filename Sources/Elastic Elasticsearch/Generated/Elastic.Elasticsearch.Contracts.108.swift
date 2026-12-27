public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Saml {
    public struct Invalidate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Saml {
    public var invalidate: Elastic.Elasticsearch.Path.Security.Saml.Invalidate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Saml.Invalidate {
    public func callAsFunction(
        queryString: String,
        acs: String? = nil,
        realm: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Saml.Invalidate.Reply.CallAsFunction {
        try await self.contract.security.saml.invalidate(ElasticElasticsearchContracts7.Security.Saml.Invalidate.RequestValues.CallAsFunction(queryString: queryString, acs: acs, realm: realm))
    }
}
