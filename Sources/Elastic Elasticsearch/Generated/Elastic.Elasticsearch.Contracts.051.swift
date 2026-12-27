public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Cache {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Cache {
    public var stats: Elastic.Elasticsearch.Path.SearchableSnapshots.Cache.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Cache.Stats {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Reply.Get {
        try await self.contract.searchableSnapshots.cache.stats.get()
    }
}
