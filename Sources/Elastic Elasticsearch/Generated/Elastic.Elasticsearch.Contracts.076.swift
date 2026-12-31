public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Security {
    public struct RoleMapping: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var roleMapping: Elastic.Elasticsearch.Path.Security.RoleMapping { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.RoleMapping {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityRoleMapping] { try await self.contract.security.roleMapping.get() }
}
