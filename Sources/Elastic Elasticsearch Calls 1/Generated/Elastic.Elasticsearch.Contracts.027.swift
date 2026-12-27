public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public struct Datafeeds: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public var datafeeds: Elastic.Elasticsearch.Path.Cat.Ml.Datafeeds { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.Datafeeds {
    public func list(
        allowNoMatch: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlDatafeedsDatafeedsRecord] {
        try await self.contract.cat.ml.datafeeds.list(
            ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery(allowNoMatch: allowNoMatch, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
