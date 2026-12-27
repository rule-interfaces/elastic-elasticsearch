public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlmSnapshotPolicyStats: Hashable, Sendable, JSON.Coded {
        public var policy: String
        public var snapshotsTaken: Int64
        public var snapshotsFailed: Int64
        public var snapshotsDeleted: Int64
        public var snapshotDeletionFailures: Int64

        public init(policy: String, snapshotsTaken: Int64, snapshotsFailed: Int64, snapshotsDeleted: Int64, snapshotDeletionFailures: Int64) {
            self.policy = policy
            self.snapshotsTaken = snapshotsTaken
            self.snapshotsFailed = snapshotsFailed
            self.snapshotsDeleted = snapshotsDeleted
            self.snapshotDeletionFailures = snapshotDeletionFailures
        }
    }
}
