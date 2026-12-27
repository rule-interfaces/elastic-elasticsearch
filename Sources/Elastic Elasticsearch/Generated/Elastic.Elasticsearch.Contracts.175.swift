public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public var stats: Elastic.Elasticsearch.Path.Watcher.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Watcher.Stats {
    public func get(
        emitStacktraces: Bool? = nil,
        metric: ElasticElasticsearchContracts8.Watcher.Stats.Request.GetQuery.Metric? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Stats.Reply.GetQuery {
        try await self.contract.watcher.stats.get(ElasticElasticsearchContracts8.Watcher.Stats.Request.GetQuery(emitStacktraces: emitStacktraces, metric: metric))
    }
}
