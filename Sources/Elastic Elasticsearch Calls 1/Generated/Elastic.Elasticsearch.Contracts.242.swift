public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct TrainedModels: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var trainedModels: Elastic.Elasticsearch.Path.Ml.TrainedModels { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.TrainedModels {
    public func get(
        allowNoMatch: Bool? = nil,
        decompressDefinition: Bool? = nil,
        excludeGenerated: Bool? = nil,
        from: Int64? = nil,
        include: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.Include? = nil,
        size: Int64? = nil,
        tags: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.Tags? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Reply.GetQuery {
        try await self.contract.ml.trainedModels.get(
            ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery(
                allowNoMatch: allowNoMatch,
                decompressDefinition: decompressDefinition,
                excludeGenerated: excludeGenerated,
                from: from,
                include: include,
                size: size,
                tags: tags
            )
        )
    }
}
