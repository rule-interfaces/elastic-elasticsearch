public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model {
    public var stats: Elastic.Elasticsearch.Path.Ml.Model.Stats { .init(contract: contract, modelId: modelId) }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Stats {
    public func get(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Reply.GetModelId {
        try await self.contract.ml.trainedModels.stats.get(
            modelId: self.modelId,
            ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Request.GetModelIdQuery(allowNoMatch: allowNoMatch, from: from, size: size)
        )
    }
}
