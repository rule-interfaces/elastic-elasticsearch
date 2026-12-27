public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotRepositoryAnalyzeDetailsInfo: Hashable, Sendable, JSON.Coded {
        public var blob: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeBlobDetails
        public var writeElapsed: Elastic.Elasticsearch.Duration
        public var writeElapsedNanos: Int64
        public var writeThrottled: Elastic.Elasticsearch.Duration
        public var writeThrottledNanos: Int64
        public var writerNode: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeSnapshotNodeInfo
        public var overwriteElapsed: Elastic.Elasticsearch.Duration?
        public var overwriteElapsedNanos: Int64?

        public init(
            blob: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeBlobDetails,
            writeElapsed: Elastic.Elasticsearch.Duration,
            writeElapsedNanos: Int64,
            writeThrottled: Elastic.Elasticsearch.Duration,
            writeThrottledNanos: Int64,
            writerNode: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeSnapshotNodeInfo,
            overwriteElapsed: Elastic.Elasticsearch.Duration? = nil,
            overwriteElapsedNanos: Int64? = nil
        ) {
            self.blob = blob
            self.writeElapsed = writeElapsed
            self.writeElapsedNanos = writeElapsedNanos
            self.writeThrottled = writeThrottled
            self.writeThrottledNanos = writeThrottledNanos
            self.writerNode = writerNode
            self.overwriteElapsed = overwriteElapsed
            self.overwriteElapsedNanos = overwriteElapsedNanos
        }
    }
}
