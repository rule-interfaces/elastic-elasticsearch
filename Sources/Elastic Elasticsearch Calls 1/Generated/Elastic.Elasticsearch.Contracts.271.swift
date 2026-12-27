public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item {
    public var stats: Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item.Stats { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item.Stats {
    public func get(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        verbose: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Reply.GetId {
        try await self.contract.ml.dataFrame.analytics.stats.get(
            id: self.id,
            ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats.Request.GetIdQuery(allowNoMatch: allowNoMatch, from: from, size: size, verbose: verbose)
        )
    }
}
