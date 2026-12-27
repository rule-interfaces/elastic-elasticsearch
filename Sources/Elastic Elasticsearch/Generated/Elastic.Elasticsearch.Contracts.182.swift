public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Watcher {
    public struct Metric: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public func metric(_ metric: String) -> Elastic.Elasticsearch.Path.Watcher.Metric { .init(contract: contract, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Watcher.Metric {
    public func get(
        emitStacktraces: Bool? = nil,
        metric: ElasticElasticsearchContracts8.Watcher.Stats.Request.GetMetricQuery.Metric? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Stats.Reply.GetMetric {
        try await self.contract.watcher.stats.get(metric: self.metric, ElasticElasticsearchContracts8.Watcher.Stats.Request.GetMetricQuery(emitStacktraces: emitStacktraces, metric: metric))
    }
}
