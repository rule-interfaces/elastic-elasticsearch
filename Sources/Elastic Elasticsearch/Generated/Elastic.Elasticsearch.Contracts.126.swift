public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct Namespace: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let namespace: String
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public func namespace(_ namespace: String) -> Elastic.Elasticsearch.Path.Security.Namespace { .init(contract: contract, namespace: namespace) }
}

extension Elastic.Elasticsearch.Path.Security.Namespace {
    public func get(
        type: ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery.TypeValue? = nil,
        withProfileUid: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountInfo] {
        try await self.contract.security.service.get(namespace: self.namespace, ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceQuery(type: type, withProfileUid: withProfileUid))
    }
}
