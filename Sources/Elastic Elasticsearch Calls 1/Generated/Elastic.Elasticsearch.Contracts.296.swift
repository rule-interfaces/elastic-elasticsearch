import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml.Model {
    public struct Part: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
        package let part: Int64
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model {
    public func part(_ part: Int64) -> Elastic.Elasticsearch.Path.Ml.Model.Part { .init(contract: contract, modelId: modelId, part: part) }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Part {
    public func replace(definition: String, totalDefinitionLength: Int64, totalParts: Int64) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.trainedModels.definition.replace(
            modelId: self.modelId,
            part: self.part,
            ElasticElasticsearchContracts5.Ml.TrainedModels.Definition.Request.Replace(definition: definition, totalDefinitionLength: totalDefinitionLength, totalParts: totalParts)
        )
    }
}
