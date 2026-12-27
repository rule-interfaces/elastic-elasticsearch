public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsRateAggregate: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var meta: [String: JSON]?
        public var valueAsString: String?

        public init(value: Double, meta: [String: JSON]? = nil, valueAsString: String? = nil) {
            self.value = value
            self.meta = meta
            self.valueAsString = valueAsString
        }
    }
}
