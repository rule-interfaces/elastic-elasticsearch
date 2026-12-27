public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSnapshotIndexStats: Hashable, Sendable, JSON.Coded {
        public var shards: [String: Elastic.Elasticsearch.SnapshotSnapshotShardsStatus]
        public var shardsStats: Elastic.Elasticsearch.SnapshotShardsStats
        public var stats: Elastic.Elasticsearch.SnapshotSnapshotStats

        public init(shards: [String: Elastic.Elasticsearch.SnapshotSnapshotShardsStatus], shardsStats: Elastic.Elasticsearch.SnapshotShardsStats, stats: Elastic.Elasticsearch.SnapshotSnapshotStats) {
            self.shards = shards
            self.shardsStats = shardsStats
            self.stats = stats
        }
    }
}
