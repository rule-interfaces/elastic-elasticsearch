public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchableSnapshotsMountMountedSnapshot: Hashable, Sendable, JSON.Coded {
        public var snapshot: String
        public var indices: Elastic.Elasticsearch.Indices
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(snapshot: String, indices: Elastic.Elasticsearch.Indices, shards: Elastic.Elasticsearch.ShardStatistics) {
            self.snapshot = snapshot
            self.indices = indices
            self.shards = shards
        }
    }
}
