public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelInferenceStats: Hashable, Sendable, JSON.Coded {
        public var cacheMissCount: Int64
        public var failureCount: Int64
        public var inferenceCount: Int64
        public var missingAllFieldsCount: Int64
        public var timestamp: Int64

        public init(cacheMissCount: Int64, failureCount: Int64, inferenceCount: Int64, missingAllFieldsCount: Int64, timestamp: Int64) {
            self.cacheMissCount = cacheMissCount
            self.failureCount = failureCount
            self.inferenceCount = inferenceCount
            self.missingAllFieldsCount = missingAllFieldsCount
            self.timestamp = timestamp
        }
    }
}
