public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import JSON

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
        deferDefinitionDecompression: Bool? = nil,
        waitForCompletion: Bool? = nil,
        compressedDefinition: String? = nil,
        definition: Elastic.Elasticsearch.MlPutTrainedModelDefinition? = nil,
        description: String? = nil,
        inferenceConfig: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.MlInferenceConfigCreateContainer>? = nil,
        input: Elastic.Elasticsearch.MlPutTrainedModelInput? = nil,
        metadata: JSON? = nil,
        modelType: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace.ModelType? = nil,
        modelSizeBytes: Int64? = nil,
        platformArchitecture: String? = nil,
        tags: [String]? = nil,
        prefixStrings: Elastic.Elasticsearch.MlTrainedModelPrefixStrings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MlTrainedModelConfig {
        try await self.contract.ml.trainedModels.replace(
            modelId: self.modelId,
            ElasticElasticsearchContracts5.Ml.TrainedModels.Request.ReplaceQuery(deferDefinitionDecompression: deferDefinitionDecompression, waitForCompletion: waitForCompletion),
            ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace(
                compressedDefinition: compressedDefinition,
                definition: definition,
                description: description,
                inferenceConfig: inferenceConfig,
                input: input,
                metadata: metadata,
                modelType: modelType,
                modelSizeBytes: modelSizeBytes,
                platformArchitecture: platformArchitecture,
                tags: tags,
                prefixStrings: prefixStrings
            )
        )
    }

    public func delete(force: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.trainedModels.delete(modelId: self.modelId, ElasticElasticsearchContracts5.Ml.TrainedModels.Request.DeleteQuery(force: force, timeout: timeout))
    }

    public func infer(
        docs: [[String: JSON]],
        timeout: String? = nil,
        inferenceConfig: Elastic.Elasticsearch.MlInferenceConfigUpdateContainer? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Reply.Infer {
        try await self.contract.ml.trainedModels.infer(
            modelId: self.modelId,
            ElasticElasticsearchContracts5.Ml.TrainedModels.Request.InferQuery(timeout: timeout),
            ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Infer(docs: docs, inferenceConfig: inferenceConfig)
        )
    }
}
