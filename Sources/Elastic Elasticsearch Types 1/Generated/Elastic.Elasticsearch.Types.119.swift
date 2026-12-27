public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsScriptedMetricAggregate: Hashable, Sendable, JSON.Coded {
        public var value: JSON
        public var meta: [String: JSON]?

        public init(value: JSON, meta: [String: JSON]? = nil) {
            self.value = value
            self.meta = meta
        }
    }
}
