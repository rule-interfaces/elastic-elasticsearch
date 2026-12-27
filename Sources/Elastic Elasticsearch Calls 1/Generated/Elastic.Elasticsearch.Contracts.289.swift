public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment {
    public struct Stop: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment {
    public var stop: Elastic.Elasticsearch.Path.Ml.Model.Deployment.Stop { .init(contract: contract, modelId: modelId) }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment.Stop {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.Reply.CallAsFunction {
        try await self.contract.ml.trainedModels.deployment.stop(modelId: self.modelId, query, request)
    }
}
