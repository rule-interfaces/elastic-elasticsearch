public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlExponentialAverageCalculationContext: Hashable, Sendable, JSON.Coded {
        public var incrementalMetricValueMs: Double
        public var latestTimestamp: Int64?
        public var previousExponentialAverageMs: Double?

        public init(incrementalMetricValueMs: Double, latestTimestamp: Int64? = nil, previousExponentialAverageMs: Double? = nil) {
            self.incrementalMetricValueMs = incrementalMetricValueMs
            self.latestTimestamp = latestTimestamp
            self.previousExponentialAverageMs = previousExponentialAverageMs
        }
    }
}
