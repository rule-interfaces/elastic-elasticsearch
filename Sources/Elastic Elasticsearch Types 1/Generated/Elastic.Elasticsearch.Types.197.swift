public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsStandardDeviationBoundsAsString: Hashable, Sendable, JSON.Coded {
        public var upper: String
        public var lower: String
        public var upperPopulation: String
        public var lowerPopulation: String
        public var upperSampling: String
        public var lowerSampling: String

        public init(upper: String, lower: String, upperPopulation: String, lowerPopulation: String, upperSampling: String, lowerSampling: String) {
            self.upper = upper
            self.lower = lower
            self.upperPopulation = upperPopulation
            self.lowerPopulation = lowerPopulation
            self.upperSampling = upperSampling
            self.lowerSampling = lowerSampling
        }
    }
}
