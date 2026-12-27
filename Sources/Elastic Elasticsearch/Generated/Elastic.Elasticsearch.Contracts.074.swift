public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Security.User {
    public struct HasPrivileges: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.User {
    public var hasPrivileges: Elastic.Elasticsearch.Path.Security.User.HasPrivileges { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.User.HasPrivileges {
    public func get(
        application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
        cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
        index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply.GetRequest {
        try await self.contract.security.user.hasPrivileges.get(
            ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.GetRequest(application: application, cluster: cluster, index: index)
        )
    }

    public func callAsFunction(
        application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
        cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
        index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply.CallAsFunctionRequest {
        try await self.contract.security.user.hasPrivileges(
            ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.CallAsFunctionRequest(application: application, cluster: cluster, index: index)
        )
    }
}
