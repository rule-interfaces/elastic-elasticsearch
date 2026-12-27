public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Datafeeds {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeeds {
    public var stats: Elastic.Elasticsearch.Path.Ml.Datafeeds.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeeds.Stats {
    public func get(allowNoMatch: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Reply.GetQuery {
        try await self.contract.ml.datafeeds.stats.get(ElasticElasticsearchContracts5.Ml.Datafeeds.Stats.Request.GetQuery(allowNoMatch: allowNoMatch))
    }
}
