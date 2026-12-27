public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsDistributionChange: Hashable, Sendable, JSON.Coded {
        public var pValue: Double
        public var changePoint: Int64

        public init(pValue: Double, changePoint: Int64) {
            self.pValue = pValue
            self.changePoint = changePoint
        }
    }
}
