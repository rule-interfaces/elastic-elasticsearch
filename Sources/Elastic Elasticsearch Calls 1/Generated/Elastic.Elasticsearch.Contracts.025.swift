public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Cat.Ml.DataFrame {
    public struct Analytics: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.DataFrame {
    public var analytics: Elastic.Elasticsearch.Path.Cat.Ml.DataFrame.Analytics { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.DataFrame.Analytics {
    public func list(
        allowNoMatch: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlDataFrameAnalyticsDataFrameAnalyticsRecord] {
        try await self.contract.cat.ml.dataFrame.analytics.list(
            ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery(allowNoMatch: allowNoMatch, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
