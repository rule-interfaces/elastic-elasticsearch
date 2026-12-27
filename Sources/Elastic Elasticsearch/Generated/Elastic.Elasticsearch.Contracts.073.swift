public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.User {
    public struct Privileges: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.User {
    public var privileges: Elastic.Elasticsearch.Path.Security.User.Privileges { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.User.Privileges {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Privileges.Reply.Get { try await self.contract.security.user.privileges.get() }
}
