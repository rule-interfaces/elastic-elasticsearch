public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMlInference: Hashable, Sendable, JSON.Coded {
        public var ingestProcessors: [String: Elastic.Elasticsearch.XpackUsageMlInferenceIngestProcessor]
        public var trainedModels: Elastic.Elasticsearch.XpackUsageMlInferenceTrainedModels
        public var deployments: Elastic.Elasticsearch.XpackUsageMlInferenceDeployments?

        public init(
            ingestProcessors: [String: Elastic.Elasticsearch.XpackUsageMlInferenceIngestProcessor],
            trainedModels: Elastic.Elasticsearch.XpackUsageMlInferenceTrainedModels,
            deployments: Elastic.Elasticsearch.XpackUsageMlInferenceDeployments? = nil
        ) {
            self.ingestProcessors = ingestProcessors
            self.trainedModels = trainedModels
            self.deployments = deployments
        }
    }
}
