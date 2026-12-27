public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var stats: Elastic.Elasticsearch.Path.Item.Ccr.Stats { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.Stats {
    public func get(timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Stats.Reply.GetIndex {
        try await self.contract.ccr.stats.get(index: self.index, ElasticElasticsearchContracts1.Ccr.Stats.Request.GetIndexQuery(timeout: timeout))
    }
}
