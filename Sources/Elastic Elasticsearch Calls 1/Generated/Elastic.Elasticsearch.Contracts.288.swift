public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment {
    public struct Start: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment {
    public var start: Elastic.Elasticsearch.Path.Ml.Model.Deployment.Start { .init(contract: contract, modelId: modelId) }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment.Start {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.Reply.CallAsFunction {
        try await self.contract.ml.trainedModels.deployment.start(modelId: self.modelId, query, request)
    }
}
