import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml.Model {
    public struct Vocabulary: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model {
    public var vocabulary: Elastic.Elasticsearch.Path.Ml.Model.Vocabulary { .init(contract: contract, modelId: modelId) }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Vocabulary {
    public func replace(vocabulary: [String], merges: [String]? = nil, scores: [Double]? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.trainedModels.vocabulary.replace(
            modelId: self.modelId,
            ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary.Request.Replace(vocabulary: vocabulary, merges: merges, scores: scores)
        )
    }
}
