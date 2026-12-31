public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportDataStreamLifecycleDetails: Hashable, Sendable, JSON.Coded {
        public var stagnatingBackingIndicesCount: Int64
        public var totalBackingIndicesInError: Int64
        public var stagnatingBackingIndices: [Elastic.Elasticsearch.HealthReportStagnatingBackingIndices]?

        public init(stagnatingBackingIndicesCount: Int64, totalBackingIndicesInError: Int64, stagnatingBackingIndices: [Elastic.Elasticsearch.HealthReportStagnatingBackingIndices]? = nil) {
            self.stagnatingBackingIndicesCount = stagnatingBackingIndicesCount
            self.totalBackingIndicesInError = totalBackingIndicesInError
            self.stagnatingBackingIndices = stagnatingBackingIndices
        }
    }
}
