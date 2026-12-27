public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Security.Saml {
    public struct CompleteLogout: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Saml {
    public var completeLogout: Elastic.Elasticsearch.Path.Security.Saml.CompleteLogout { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Saml.CompleteLogout {
    public func callAsFunction(realm: String, ids: Elastic.Elasticsearch.Ids, queryString: String? = nil, content: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.saml.completeLogout(
            ElasticElasticsearchContracts7.Security.Saml.CompleteLogout.RequestValues.CallAsFunction(realm: realm, ids: ids, queryString: queryString, content: content)
        )
    }
}
