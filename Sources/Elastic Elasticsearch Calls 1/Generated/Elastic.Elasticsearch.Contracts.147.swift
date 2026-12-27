public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.DataStream {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.DataStream {
    public var stats: Elastic.Elasticsearch.Path.DataStream.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.DataStream.Stats {
    public func get(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Stats.Reply.GetQuery {
        try await self.contract.dataStream.stats.get(ElasticElasticsearchContracts3.DataStream.Stats.Request.GetQuery(expandWildcards: expandWildcards))
    }
}
