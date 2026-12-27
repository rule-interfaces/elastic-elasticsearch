public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportFileSettingsIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var failureStreak: Int64
        public var mostRecentFailure: String

        public init(failureStreak: Int64, mostRecentFailure: String) {
            self.failureStreak = failureStreak
            self.mostRecentFailure = mostRecentFailure
        }
    }
}
