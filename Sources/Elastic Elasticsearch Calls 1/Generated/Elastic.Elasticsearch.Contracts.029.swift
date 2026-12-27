public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public struct TrainedModels: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat.Ml {
    public var trainedModels: Elastic.Elasticsearch.Path.Cat.Ml.TrainedModels { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Ml.TrainedModels {
    public func list(
        allowNoMatch: Bool? = nil,
        h: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatTrainedModelsColumnsForm? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlTrainedModelsTrainedModelsRecord] {
        try await self.contract.cat.ml.trainedModels.list(
            ElasticElasticsearchContracts1.Cat.Ml.TrainedModels.Request.ListQuery(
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
