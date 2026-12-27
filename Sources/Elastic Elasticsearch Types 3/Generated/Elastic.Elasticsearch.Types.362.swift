import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMlInferenceTrainedModels: Hashable, Sendable, JSON.Coded {
        @Named("_all")
        public var all: Elastic.Elasticsearch.XpackUsageMlCounter
        public var estimatedOperations: Elastic.Elasticsearch.MlJobStatistics?
        public var estimatedHeapMemoryUsageBytes: Elastic.Elasticsearch.MlJobStatistics?
        public var count: Elastic.Elasticsearch.XpackUsageMlInferenceTrainedModelsCount?
        public var modelSizeBytes: Elastic.Elasticsearch.MlJobStatistics?

        public init(
            all: Elastic.Elasticsearch.XpackUsageMlCounter,
            estimatedOperations: Elastic.Elasticsearch.MlJobStatistics? = nil,
            estimatedHeapMemoryUsageBytes: Elastic.Elasticsearch.MlJobStatistics? = nil,
            count: Elastic.Elasticsearch.XpackUsageMlInferenceTrainedModelsCount? = nil,
            modelSizeBytes: Elastic.Elasticsearch.MlJobStatistics? = nil
        ) {
            self.all = all
            self.estimatedOperations = estimatedOperations
            self.estimatedHeapMemoryUsageBytes = estimatedHeapMemoryUsageBytes
            self.count = count
            self.modelSizeBytes = modelSizeBytes
        }
    }
}
