public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Privilege {
    public struct Builtin: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Privilege {
    public var builtin: Elastic.Elasticsearch.Path.Security.Privilege.Builtin { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Privilege.Builtin {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Privilege.Builtin.Reply.Get { try await self.contract.security.privilege.builtin.get() }
}
