public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics {
    public var stats: Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Stats {
    public func get(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        verbose: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Reply.GetQuery {
        try await self.contract.ml.dataFrame.analytics.stats.get(
            ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Request.GetQuery(allowNoMatch: allowNoMatch, from: from, size: size, verbose: verbose)
        )
    }
}
