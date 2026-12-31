public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportSlmIndicatorUnhealthyPolicies: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var invocationsSinceLastSuccess: [String: Int64]?

        public init(count: Int64, invocationsSinceLastSuccess: [String: Int64]? = nil) {
            self.count = count
            self.invocationsSinceLastSuccess = invocationsSinceLastSuccess
        }
    }
}
