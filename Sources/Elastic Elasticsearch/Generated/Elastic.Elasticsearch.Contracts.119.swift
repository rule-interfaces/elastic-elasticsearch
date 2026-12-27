public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Security.UserStep {
    public struct HasPrivileges: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let user: String
    }
}

extension Elastic.Elasticsearch.Path.Security.UserStep {
    public var hasPrivileges: Elastic.Elasticsearch.Path.Security.UserStep.HasPrivileges { .init(contract: contract, user: user) }
}

extension Elastic.Elasticsearch.Path.Security.UserStep.HasPrivileges {
    public func get(
        application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
        cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
        index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply.GetUser {
        try await self.contract.security.user.hasPrivileges.get(
            user: self.user,
            ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.GetUser(application: application, cluster: cluster, index: index)
        )
    }

    public func callAsFunction(
        application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
        cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
        index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.HasPrivileges.Reply.CallAsFunctionUser {
        try await self.contract.security.user.hasPrivileges(
            user: self.user,
            ElasticElasticsearchContracts7.Security.User.HasPrivileges.RequestValues.CallAsFunctionUser(application: application, cluster: cluster, index: index)
        )
    }
}
