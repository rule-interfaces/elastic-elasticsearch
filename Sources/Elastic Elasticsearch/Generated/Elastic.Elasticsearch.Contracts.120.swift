public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Security {
    public struct Application: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let application: String
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public func application(_ application: String) -> Elastic.Elasticsearch.Path.Security.Application { .init(contract: contract, application: application) }
}

extension Elastic.Elasticsearch.Path.Security.Application {
    public func clearCache() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Privilege.Reply.ClearCache {
        try await self.contract.security.privilege.clearCache(application: self.application)
    }

    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]] {
        try await self.contract.security.privilege.get(application: self.application)
    }
}
