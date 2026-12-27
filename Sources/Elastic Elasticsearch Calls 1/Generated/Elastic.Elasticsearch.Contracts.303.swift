public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Datafeed {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let datafeedId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeed {
    public var stats: Elastic.Elasticsearch.Path.Ml.Datafeed.Stats { .init(contract: contract, datafeedId: datafeedId) }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeed.Stats {
    public func get(allowNoMatch: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Reply.GetDatafeedId {
        try await self.contract.ml.datafeeds.stats.get(datafeedId: self.datafeedId, ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Request.GetDatafeedIdQuery(allowNoMatch: allowNoMatch))
    }
}
