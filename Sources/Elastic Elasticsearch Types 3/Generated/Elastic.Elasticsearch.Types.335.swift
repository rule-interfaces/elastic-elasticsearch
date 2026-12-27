public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesRepositorySnapshotStats: Hashable, Sendable, JSON.Coded {
        public var totalReadThrottledTimeNanos: Int64
        public var totalWriteThrottledTimeNanos: Int64
        public var shardSnapshotsStarted: Int64
        public var shardSnapshotsCompleted: Int64
        public var shardSnapshotsInProgress: Int64
        public var uploadedBlobs: Int64
        public var uploadedSizeInBytes: Int64
        public var totalUploadTimeInMillis: Int64
        public var totalReadTimeInMillis: Int64
        public var totalReadThrottledTime: Elastic.Elasticsearch.Duration?
        public var totalWriteThrottledTime: Elastic.Elasticsearch.Duration?
        public var uploadedSize: Elastic.Elasticsearch.ByteSize?
        public var totalUploadTime: Elastic.Elasticsearch.Duration?
        public var totalReadTime: Elastic.Elasticsearch.Duration?

        public init(
            totalReadThrottledTimeNanos: Int64,
            totalWriteThrottledTimeNanos: Int64,
            shardSnapshotsStarted: Int64,
            shardSnapshotsCompleted: Int64,
            shardSnapshotsInProgress: Int64,
            uploadedBlobs: Int64,
            uploadedSizeInBytes: Int64,
            totalUploadTimeInMillis: Int64,
            totalReadTimeInMillis: Int64,
            totalReadThrottledTime: Elastic.Elasticsearch.Duration? = nil,
            totalWriteThrottledTime: Elastic.Elasticsearch.Duration? = nil,
            uploadedSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalUploadTime: Elastic.Elasticsearch.Duration? = nil,
            totalReadTime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.totalReadThrottledTimeNanos = totalReadThrottledTimeNanos
            self.totalWriteThrottledTimeNanos = totalWriteThrottledTimeNanos
            self.shardSnapshotsStarted = shardSnapshotsStarted
            self.shardSnapshotsCompleted = shardSnapshotsCompleted
            self.shardSnapshotsInProgress = shardSnapshotsInProgress
            self.uploadedBlobs = uploadedBlobs
            self.uploadedSizeInBytes = uploadedSizeInBytes
            self.totalUploadTimeInMillis = totalUploadTimeInMillis
            self.totalReadTimeInMillis = totalReadTimeInMillis
            self.totalReadThrottledTime = totalReadThrottledTime
            self.totalWriteThrottledTime = totalWriteThrottledTime
            self.uploadedSize = uploadedSize
            self.totalUploadTime = totalUploadTime
            self.totalReadTime = totalReadTime
        }
    }
}
