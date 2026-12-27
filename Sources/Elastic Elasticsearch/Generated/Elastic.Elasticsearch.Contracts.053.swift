public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.SearchableSnapshots {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots {
    public var stats: Elastic.Elasticsearch.Path.SearchableSnapshots.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Stats {
    public func get(
        level: ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetQuery.Level? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Reply.GetQuery {
        try await self.contract.searchableSnapshots.stats.get(ElasticElasticsearchContracts6.SearchableSnapshots.Stats.Request.GetQuery(level: level))
    }
}
