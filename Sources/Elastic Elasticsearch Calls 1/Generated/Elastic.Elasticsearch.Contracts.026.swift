public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Cat.Ml.DataFrame.Analytics {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.DataFrame.Analytics {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Cat.Ml.DataFrame.Analytics.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.DataFrame.Analytics.Item {
    public func list(
        allowNoMatch: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlDataFrameAnalyticsDataFrameAnalyticsRecord] {
        try await self.contract.cat.ml.dataFrame.analytics.list(
            id: self.id,
            ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery(allowNoMatch: allowNoMatch, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
