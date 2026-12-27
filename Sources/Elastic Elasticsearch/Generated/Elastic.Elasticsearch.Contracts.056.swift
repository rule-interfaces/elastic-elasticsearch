public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Item.Cache {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
    }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Item.Cache {
    public var stats: Elastic.Elasticsearch.Path.SearchableSnapshots.Item.Cache.Stats { .init(contract: contract, nodeId: nodeId) }
}

extension Elastic.Elasticsearch.Path.SearchableSnapshots.Item.Cache.Stats {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Stats.Reply.GetNodeId {
        try await self.contract.searchableSnapshots.cache.stats.get(nodeId: self.nodeId)
    }
}
