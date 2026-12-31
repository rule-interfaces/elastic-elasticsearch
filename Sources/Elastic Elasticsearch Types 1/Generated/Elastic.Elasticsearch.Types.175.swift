public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAdaptiveAllocations: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var maxNumberOfAllocations: Int64?
        public var minNumberOfAllocations: Int64?

        public init(enabled: Bool? = nil, maxNumberOfAllocations: Int64? = nil, minNumberOfAllocations: Int64? = nil) {
            self.enabled = enabled
            self.maxNumberOfAllocations = maxNumberOfAllocations
            self.minNumberOfAllocations = minNumberOfAllocations
        }
    }
}
