public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public struct Datafeed: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let datafeedId: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public func datafeed(_ datafeedId: String) -> Elastic.Elasticsearch.Path.Cat.Ml.Datafeed { .init(contract: contract, datafeedId: datafeedId) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.Datafeed {
    public func list(
        allowNoMatch: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlDatafeedsDatafeedsRecord] {
        try await self.contract.cat.ml.datafeeds.list(
            datafeedId: self.datafeedId,
            ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery(allowNoMatch: allowNoMatch, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
