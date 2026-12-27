public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCumulativeCardinalityAggregate: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var meta: [String: JSON]?
        public var valueAsString: String?

        public init(value: Int64, meta: [String: JSON]? = nil, valueAsString: String? = nil) {
            self.value = value
            self.meta = meta
            self.valueAsString = valueAsString
        }
    }
}
