public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Lifecycle {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Lifecycle {
    public var stats: Elastic.Elasticsearch.Path.Lifecycle.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Lifecycle.Stats {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Lifecycle.Stats.Reply.Get { try await self.contract.lifecycle.stats.get() }
}
