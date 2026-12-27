public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Security.Profile {
    public struct HasPrivileges: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Profile {
    public var hasPrivileges: Elastic.Elasticsearch.Path.Security.Profile.HasPrivileges { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Profile.HasPrivileges {
    public func get(
        uids: [String],
        privileges: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfilePrivilegesCheck
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Reply.Get {
        try await self.contract.security.profile.hasPrivileges.get(ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.RequestValues.Get(uids: uids, privileges: privileges))
    }

    public func callAsFunction(
        uids: [String],
        privileges: Elastic.Elasticsearch.SecurityHasPrivilegesUserProfilePrivilegesCheck
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.Reply.CallAsFunction {
        try await self.contract.security.profile.hasPrivileges(ElasticElasticsearchContracts7.Security.Profile.HasPrivileges.RequestValues.CallAsFunction(uids: uids, privileges: privileges))
    }
}
