public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7

extension Elastic.Elasticsearch.Path.Security {
    public struct ServiceStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let namespace: String
        package let service: String
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public func service(_ namespace: String, _ service: String) -> Elastic.Elasticsearch.Path.Security.ServiceStep { .init(contract: contract, namespace: namespace, service: service) }
}

extension Elastic.Elasticsearch.Path.Security.ServiceStep {
    public func get(
        type: ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery.TypeValue? = nil,
        withProfileUid: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountInfo] {
        try await self.contract.security.service.get(
            namespace: self.namespace,
            service: self.service,
            ElasticElasticsearchContracts7.Security.Service.Request.GetNamespaceServiceQuery(type: type, withProfileUid: withProfileUid)
        )
    }

    public func replace(
        roles: [String],
        refresh: ElasticElasticsearchContracts7.Security.Service.Request.ReplaceQuery.Refresh? = nil,
        enabled: Bool? = nil,
        description: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Reply.Replace {
        try await self.contract.security.service.replace(
            namespace: self.namespace,
            service: self.service,
            ElasticElasticsearchContracts7.Security.Service.Request.ReplaceQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.Service.Request.Replace(roles: roles, enabled: enabled, description: description)
        )
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.Service.Request.DeleteQuery.Refresh? = nil,
        force: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Reply.Delete {
        try await self.contract.security.service.delete(
            namespace: self.namespace,
            service: self.service,
            ElasticElasticsearchContracts7.Security.Service.Request.DeleteQuery(refresh: refresh, force: force)
        )
    }
}
