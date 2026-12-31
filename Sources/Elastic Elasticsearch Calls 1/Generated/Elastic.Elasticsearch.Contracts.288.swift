public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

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
        cacheSize: Elastic.Elasticsearch.ByteSizeForm? = nil,
        deploymentId: String? = nil,
        numberOfAllocations: Int64? = nil,
        priority: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.Priority? = nil,
        queueCapacity: Int64? = nil,
        threadsPerAllocation: Int64? = nil,
        timeout: String? = nil,
        waitFor: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.WaitFor? = nil,
        adaptiveAllocations: Elastic.Elasticsearch.MlAdaptiveAllocationsSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.Reply.CallAsFunction {
        try await self.contract.ml.trainedModels.deployment.start(
            modelId: self.modelId,
            ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery(
                cacheSize: cacheSize,
                deploymentId: deploymentId,
                numberOfAllocations: numberOfAllocations,
                priority: priority,
                queueCapacity: queueCapacity,
                threadsPerAllocation: threadsPerAllocation,
                timeout: timeout,
                waitFor: waitFor
            ),
            ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunction(adaptiveAllocations: adaptiveAllocations)
        )
    }
}
