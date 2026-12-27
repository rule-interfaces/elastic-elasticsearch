import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml.Model {
    public struct ModelAlias: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
        package let modelAlias: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model {
    public func modelAlias(_ modelAlias: String) -> Elastic.Elasticsearch.Path.Ml.Model.ModelAlias { .init(contract: contract, modelId: modelId, modelAlias: modelAlias) }
}

extension Elastic.Elasticsearch.Path.Ml.Model.ModelAlias {
    public func replace(reassign: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.trainedModels.modelAliases.replace(
            modelId: self.modelId,
            modelAlias: self.modelAlias,
            ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Request.ReplaceQuery(reassign: reassign)
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.trainedModels.modelAliases.delete(modelId: self.modelId, modelAlias: self.modelAlias)
    }
}
