public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsMatrixStatsFields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var count: Int64
        public var mean: Double
        public var variance: Double
        public var skewness: Double
        public var kurtosis: Double
        public var covariance: [String: Double]
        public var correlation: [String: Double]

        public init(name: String, count: Int64, mean: Double, variance: Double, skewness: Double, kurtosis: Double, covariance: [String: Double], correlation: [String: Double]) {
            self.name = name
            self.count = count
            self.mean = mean
            self.variance = variance
            self.skewness = skewness
            self.kurtosis = kurtosis
            self.covariance = covariance
            self.correlation = correlation
        }
    }
}
