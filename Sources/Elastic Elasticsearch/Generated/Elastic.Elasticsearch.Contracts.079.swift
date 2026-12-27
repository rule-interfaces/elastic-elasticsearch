public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Security {
    public struct Privilege: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var privilege: Elastic.Elasticsearch.Path.Security.Privilege { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Privilege {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]] { try await self.contract.security.privilege.get() }

    public func create(
        _ query: ElasticElasticsearchContracts7.Security.Privilege.Request.CreateQuery,
        _ request: [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]]
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityCreatedStatus]] {
        try await self.contract.security.privilege.create(query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts7.Security.Privilege.Request.ReplaceQuery,
        _ request: [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]]
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityCreatedStatus]] {
        try await self.contract.security.privilege.replace(query, request)
    }
}
