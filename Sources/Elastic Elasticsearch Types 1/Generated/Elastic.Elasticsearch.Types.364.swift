public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTrendChange: Hashable, Sendable, JSON.Coded {
        public var pValue: Double
        public var rValue: Double
        public var changePoint: Int64

        public init(pValue: Double, rValue: Double, changePoint: Int64) {
            self.pValue = pValue
            self.rValue = rValue
            self.changePoint = changePoint
        }
    }
}
