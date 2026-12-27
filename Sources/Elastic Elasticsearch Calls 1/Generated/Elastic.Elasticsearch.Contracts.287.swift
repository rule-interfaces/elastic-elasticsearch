public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment.Cache {
    public struct Clear: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment.Cache {
    public var clear: Elastic.Elasticsearch.Path.Ml.Model.Deployment.Cache.Clear { .init(contract: contract, modelId: modelId) }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment.Cache.Clear {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear.Reply.CallAsFunction {
        try await self.contract.ml.trainedModels.deployment.cache.clear(modelId: self.modelId)
    }
}
