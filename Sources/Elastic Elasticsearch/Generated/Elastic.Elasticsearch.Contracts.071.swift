public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Security {
    public struct User: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var user: Elastic.Elasticsearch.Path.Security.User { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.User {
    public func get(withProfileUid: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityUser] {
        try await self.contract.security.user.get(ElasticElasticsearchContracts7.Security.User.Request.GetQuery(withProfileUid: withProfileUid))
    }
}
