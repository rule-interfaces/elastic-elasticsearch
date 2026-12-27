public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment {
    public struct Update: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment {
    public var update: Elastic.Elasticsearch.Path.Ml.Model.Deployment.Update { .init(contract: contract, modelId: modelId) }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment.Update {
    public func create(
        _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Reply.Create {
        try await self.contract.ml.trainedModels.deployment.update.create(modelId: self.modelId, query, request)
    }
}
