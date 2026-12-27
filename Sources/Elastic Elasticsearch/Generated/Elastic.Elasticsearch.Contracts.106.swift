public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Security.Saml {
    public struct Authenticate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Saml {
    public var authenticate: Elastic.Elasticsearch.Path.Security.Saml.Authenticate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Saml.Authenticate {
    public func callAsFunction(
        content: String,
        ids: Elastic.Elasticsearch.Ids,
        realm: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Saml.Authenticate.Reply.CallAsFunction {
        try await self.contract.security.saml.authenticate(ElasticElasticsearchContracts7.Security.Saml.Authenticate.RequestValues.CallAsFunction(content: content, ids: ids, realm: realm))
    }
}
