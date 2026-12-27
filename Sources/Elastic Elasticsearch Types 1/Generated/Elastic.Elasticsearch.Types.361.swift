public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsNonStationary: Hashable, Sendable, JSON.Coded {
        public var pValue: Double
        public var rValue: Double
        public var trend: String

        public init(pValue: Double, rValue: Double, trend: String) {
            self.pValue = pValue
            self.rValue = rValue
            self.trend = trend
        }
    }
}
