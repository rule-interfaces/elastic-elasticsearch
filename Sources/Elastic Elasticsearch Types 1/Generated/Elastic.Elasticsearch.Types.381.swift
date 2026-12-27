public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportMasterIsStableIndicatorExceptionFetchingHistory: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var stackTrace: String

        public init(message: String, stackTrace: String) {
            self.message = message
            self.stackTrace = stackTrace
        }
    }
}
