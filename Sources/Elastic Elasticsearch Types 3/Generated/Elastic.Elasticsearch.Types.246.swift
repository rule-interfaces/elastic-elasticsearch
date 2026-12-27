public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlmStatistics: Hashable, Sendable, JSON.Coded {
        public var retentionDeletionTime: Elastic.Elasticsearch.Duration?
        public var retentionDeletionTimeMillis: Int64?
        public var retentionFailed: Int64?
        public var retentionRuns: Int64?
        public var retentionTimedOut: Int64?
        public var policy: String?
        public var totalSnapshotsDeleted: Int64?
        public var totalSnapshotDeletionFailures: Int64?
        public var totalSnapshotsFailed: Int64?
        public var totalSnapshotsTaken: Int64?

        public init(
            retentionDeletionTime: Elastic.Elasticsearch.Duration? = nil,
            retentionDeletionTimeMillis: Int64? = nil,
            retentionFailed: Int64? = nil,
            retentionRuns: Int64? = nil,
            retentionTimedOut: Int64? = nil,
            policy: String? = nil,
            totalSnapshotsDeleted: Int64? = nil,
            totalSnapshotDeletionFailures: Int64? = nil,
            totalSnapshotsFailed: Int64? = nil,
            totalSnapshotsTaken: Int64? = nil
        ) {
            self.retentionDeletionTime = retentionDeletionTime
            self.retentionDeletionTimeMillis = retentionDeletionTimeMillis
            self.retentionFailed = retentionFailed
            self.retentionRuns = retentionRuns
            self.retentionTimedOut = retentionTimedOut
            self.policy = policy
            self.totalSnapshotsDeleted = totalSnapshotsDeleted
            self.totalSnapshotDeletionFailures = totalSnapshotDeletionFailures
            self.totalSnapshotsFailed = totalSnapshotsFailed
            self.totalSnapshotsTaken = totalSnapshotsTaken
        }
    }
}
