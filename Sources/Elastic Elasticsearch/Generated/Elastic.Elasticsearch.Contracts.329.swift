public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.SearchableSnapshots {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.SearchableSnapshots {
    public var stats: Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Stats { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.SearchableSnapshots.Stats {
    public func get(
        level: ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetIndexQuery.Level? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Reply.GetIndex {
        try await self.contract.searchableSnapshots.stats.get(index: self.index, ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetIndexQuery(level: level))
    }
}
