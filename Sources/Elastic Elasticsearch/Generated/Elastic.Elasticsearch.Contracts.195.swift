public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path {
    public struct Ai21Inference: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let taskType: String
        package let ai21InferenceId: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func ai21Inference(_ taskType: String, _ ai21InferenceId: String) -> Elastic.Elasticsearch.Path.Ai21Inference {
        .init(contract: contract, taskType: taskType, ai21InferenceId: ai21InferenceId)
    }
}

extension Elastic.Elasticsearch.Path.Ai21Inference {
    public func replace(
        serviceSettings: Elastic.Elasticsearch.InferenceAi21ServiceSettings,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAi21 {
        try await self.contract.inference.replace(
            taskType: self.taskType,
            ai21InferenceId: self.ai21InferenceId,
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceIdQuery(timeout: timeout),
            ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceId(serviceSettings: serviceSettings)
        )
    }
}
