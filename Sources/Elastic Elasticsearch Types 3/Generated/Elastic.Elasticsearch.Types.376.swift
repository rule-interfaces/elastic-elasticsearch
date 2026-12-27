public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsRepositoryStatsCurrentCounts: Hashable, Sendable, JSON.Coded {
        public var snapshots: Int64
        public var clones: Int64
        public var finalizations: Int64
        public var deletions: Int64
        public var snapshotDeletions: Int64
        public var activeDeletions: Int64
        public var shards: Elastic.Elasticsearch.ClusterStatsRepositoryStatsShards

        public init(
            snapshots: Int64,
            clones: Int64,
            finalizations: Int64,
            deletions: Int64,
            snapshotDeletions: Int64,
            activeDeletions: Int64,
            shards: Elastic.Elasticsearch.ClusterStatsRepositoryStatsShards
        ) {
            self.snapshots = snapshots
            self.clones = clones
            self.finalizations = finalizations
            self.deletions = deletions
            self.snapshotDeletions = snapshotDeletions
            self.activeDeletions = activeDeletions
            self.shards = shards
        }
    }
}
