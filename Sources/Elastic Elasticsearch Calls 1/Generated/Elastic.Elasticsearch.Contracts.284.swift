public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml {
    public struct Model: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public func model(_ modelId: String) -> Elastic.Elasticsearch.Path.Ml.Model { .init(contract: contract, modelId: modelId) }
}

extension Elastic.Elasticsearch.Path.Ml.Model {
    public func get(
        allowNoMatch: Bool? = nil,
        decompressDefinition: Bool? = nil,
        excludeGenerated: Bool? = nil,
        from: Int64? = nil,
        include: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.Include? = nil,
        size: Int64? = nil,
        tags: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.Tags? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Reply.GetModelId {
        try await self.contract.ml.trainedModels.get(
            modelId: self.modelId,
            ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery(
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

    public func replace(
        _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MlTrainedModelConfig {
        try await self.contract.ml.trainedModels.replace(modelId: self.modelId, query, request)
    }

    public func delete(force: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.trainedModels.delete(modelId: self.modelId, ElasticElasticsearchContracts5.Ml.TrainedModels.Request.DeleteQuery(force: force, timeout: timeout))
    }

    public func infer(
        _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.InferQuery,
        _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Infer
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Reply.Infer {
        try await self.contract.ml.trainedModels.infer(modelId: self.modelId, query, request)
    }
}
