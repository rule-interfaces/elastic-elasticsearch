public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportStagnatingBackingIndices: Hashable, Sendable, JSON.Coded {
        public var indexName: String
        public var firstOccurrenceTimestamp: Int64
        public var retryCount: Int64

        public init(indexName: String, firstOccurrenceTimestamp: Int64, retryCount: Int64) {
            self.indexName = indexName
            self.firstOccurrenceTimestamp = firstOccurrenceTimestamp
            self.retryCount = retryCount
        }
    }
}
