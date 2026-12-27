public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsHoltLinearModelSettings: Hashable, Sendable, JSON.Coded {
        public var alpha: Double?
        public var beta: Double?

        public init(alpha: Double? = nil, beta: Double? = nil) {
            self.alpha = alpha
            self.beta = beta
        }
    }
}
