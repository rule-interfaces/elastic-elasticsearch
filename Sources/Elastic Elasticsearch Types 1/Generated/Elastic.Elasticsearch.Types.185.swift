public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsHdrMethod: Hashable, Sendable, JSON.Coded {
        public var numberOfSignificantValueDigits: Int64?

        public init(numberOfSignificantValueDigits: Int64? = nil) {
            self.numberOfSignificantValueDigits = numberOfSignificantValueDigits
        }
    }
}
