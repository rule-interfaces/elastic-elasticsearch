public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotRepositoryAnalyzeWriteSummaryInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var totalElapsed: Elastic.Elasticsearch.Duration
        public var totalElapsedNanos: Int64
        public var totalSize: Elastic.Elasticsearch.ByteSize
        public var totalSizeBytes: Int64
        public var totalThrottled: Elastic.Elasticsearch.Duration
        public var totalThrottledNanos: Int64

        public init(
            count: Int64,
            totalElapsed: Elastic.Elasticsearch.Duration,
            totalElapsedNanos: Int64,
            totalSize: Elastic.Elasticsearch.ByteSize,
            totalSizeBytes: Int64,
            totalThrottled: Elastic.Elasticsearch.Duration,
            totalThrottledNanos: Int64
        ) {
            self.count = count
            self.totalElapsed = totalElapsed
            self.totalElapsedNanos = totalElapsedNanos
            self.totalSize = totalSize
            self.totalSizeBytes = totalSizeBytes
            self.totalThrottled = totalThrottled
            self.totalThrottledNanos = totalThrottledNanos
        }
    }
}
