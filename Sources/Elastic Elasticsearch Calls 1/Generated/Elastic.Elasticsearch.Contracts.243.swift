public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.TrainedModels {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.TrainedModels {
    public var stats: Elastic.Elasticsearch.Path.Ml.TrainedModels.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.TrainedModels.Stats {
    public func get(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Reply.GetQuery {
        try await self.contract.ml.trainedModels.stats.get(ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Request.GetQuery(allowNoMatch: allowNoMatch, from: from, size: size))
    }
}
