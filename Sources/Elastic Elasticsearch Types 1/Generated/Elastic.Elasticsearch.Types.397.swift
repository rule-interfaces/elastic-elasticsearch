public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsBucketCorrelationFunctionCountCorrelationIndicator: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var expectations: [Double]
        public var fractions: [Double]?

        public init(docCount: Int64, expectations: [Double], fractions: [Double]? = nil) {
            self.docCount = docCount
            self.expectations = expectations
            self.fractions = fractions
        }
    }
}
