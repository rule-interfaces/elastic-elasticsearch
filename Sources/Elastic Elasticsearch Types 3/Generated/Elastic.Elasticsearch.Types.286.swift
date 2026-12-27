public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportDlmFrozenTransitionsIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var transitionsEnabled: Bool?
        public var serviceRunning: Bool?
        public var defaultRepositoryConfigured: Bool?
        public var overdueIndicesCount: Int64?
        public var overdueIndicesCountByState: [String: Int64]?
        public var overdueIndicesSample: [Elastic.Elasticsearch.HealthReportDlmFrozenTransitionOverdueIndex]?
        public var generatedAtMillis: Int64?

        public init(
            transitionsEnabled: Bool? = nil,
            serviceRunning: Bool? = nil,
            defaultRepositoryConfigured: Bool? = nil,
            overdueIndicesCount: Int64? = nil,
            overdueIndicesCountByState: [String: Int64]? = nil,
            overdueIndicesSample: [Elastic.Elasticsearch.HealthReportDlmFrozenTransitionOverdueIndex]? = nil,
            generatedAtMillis: Int64? = nil
        ) {
            self.transitionsEnabled = transitionsEnabled
            self.serviceRunning = serviceRunning
            self.defaultRepositoryConfigured = defaultRepositoryConfigured
            self.overdueIndicesCount = overdueIndicesCount
            self.overdueIndicesCountByState = overdueIndicesCountByState
            self.overdueIndicesSample = overdueIndicesSample
            self.generatedAtMillis = generatedAtMillis
        }
    }
}
