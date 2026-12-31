public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsEwmaModelSettings: Hashable, Sendable, JSON.Coded {
        public var alpha: Double?

        public init(alpha: Double? = nil) {
            self.alpha = alpha
        }
    }
}
