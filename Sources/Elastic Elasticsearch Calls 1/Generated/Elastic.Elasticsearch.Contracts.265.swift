public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.DataFrame {
    public struct Analytics: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame {
    public var analytics: Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics {
    public func get(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        excludeGenerated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.GetQuery {
        try await self.contract.ml.dataFrame.analytics.get(
            ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.GetQuery(allowNoMatch: allowNoMatch, from: from, size: size, excludeGenerated: excludeGenerated)
        )
    }
}
