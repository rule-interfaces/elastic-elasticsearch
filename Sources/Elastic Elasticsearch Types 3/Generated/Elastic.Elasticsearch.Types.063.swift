public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceElserServiceSettings: Hashable, Sendable, JSON.Coded {
        public var numAllocations: Int64
        public var numThreads: Int64
        public var adaptiveAllocations: Elastic.Elasticsearch.InferenceAdaptiveAllocations?

        public init(numAllocations: Int64, numThreads: Int64, adaptiveAllocations: Elastic.Elasticsearch.InferenceAdaptiveAllocations? = nil) {
            self.numAllocations = numAllocations
            self.numThreads = numThreads
            self.adaptiveAllocations = adaptiveAllocations
        }
    }
}
