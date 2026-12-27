public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMlInferenceIngestProcessorCount: Hashable, Sendable, JSON.Coded {
        public var max: Int64
        public var sum: Int64
        public var min: Int64

        public init(max: Int64, sum: Int64, min: Int64) {
            self.max = max
            self.sum = sum
            self.min = min
        }
    }
}
