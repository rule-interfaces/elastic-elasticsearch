public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public struct Model: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public func model(_ modelId: String) -> Elastic.Elasticsearch.Path.Cat.Ml.Model { .init(contract: contract, modelId: modelId) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.Model {
    public func list(
        allowNoMatch: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlTrainedModelsTrainedModelsRecord] {
        try await self.contract.cat.ml.trainedModels.list(
            modelId: self.modelId,
            ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListModelIdQuery(
                allowNoMatch: allowNoMatch,
                h: h,
                s: s,
                from: from,
                size: size,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
