public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Saml {
    public struct Realm: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let realmName: String
    }
}

extension Elastic.Elasticsearch.Path.Security.Saml {
    public func realm(_ realmName: String) -> Elastic.Elasticsearch.Path.Security.Saml.Realm { .init(contract: contract, realmName: realmName) }
}

extension Elastic.Elasticsearch.Path.Security.Saml.Realm {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Saml.Metadata.Reply.Get {
        try await self.contract.security.saml.metadata.get(realmName: self.realmName)
    }
}
