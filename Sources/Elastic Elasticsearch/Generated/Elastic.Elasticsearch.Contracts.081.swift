public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Security.Privilege {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let application: String
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Security.Privilege {
    public func callAsFunction(_ application: String, _ name: String) -> Elastic.Elasticsearch.Path.Security.Privilege.Item { .init(contract: contract, application: application, name: name) }
}

extension Elastic.Elasticsearch.Path.Security.Privilege.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityPutPrivilegesActions]] {
        try await self.contract.security.privilege.get(application: self.application, name: self.name)
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.Privilege.Request.DeleteQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: [String: Elastic.Elasticsearch.SecurityDeletePrivilegesFoundStatus]] {
        try await self.contract.security.privilege.delete(application: self.application, name: self.name, ElasticElasticsearchContracts7.Security.Privilege.Request.DeleteQuery(refresh: refresh))
    }
}
