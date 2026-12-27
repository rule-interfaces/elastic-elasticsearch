public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsSnapshotCurrentCounts: Hashable, Sendable, JSON.Coded {
        public var snapshots: Int64
        public var shardSnapshots: Int64
        public var snapshotDeletions: Int64
        public var concurrentOperations: Int64
        public var cleanups: Int64

        public init(snapshots: Int64, shardSnapshots: Int64, snapshotDeletions: Int64, concurrentOperations: Int64, cleanups: Int64) {
            self.snapshots = snapshots
            self.shardSnapshots = shardSnapshots
            self.snapshotDeletions = snapshotDeletions
            self.concurrentOperations = concurrentOperations
            self.cleanups = cleanups
        }
    }
}
