public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotRestoreSnapshotRestore: Hashable, Sendable, JSON.Coded {
        public var indices: [String]
        public var snapshot: String
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(indices: [String], snapshot: String, shards: Elastic.Elasticsearch.ShardStatistics) {
            self.indices = indices
            self.snapshot = snapshot
            self.shards = shards
        }
    }
}
