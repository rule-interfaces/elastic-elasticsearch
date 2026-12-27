public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct Authenticate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var authenticate: Elastic.Elasticsearch.Path.Security.Authenticate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Authenticate {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get { try await self.contract.security.authenticate.get() }
}
