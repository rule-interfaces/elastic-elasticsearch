public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var stats: Elastic.Elasticsearch.Path.Security.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Stats {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Stats.Reply.Get { try await self.contract.security.stats.get() }
}
