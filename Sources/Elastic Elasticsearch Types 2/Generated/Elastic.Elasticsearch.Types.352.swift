public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterIndicesShardsIndex: Hashable, Sendable, JSON.Coded {
        public var primaries: Elastic.Elasticsearch.ClusterStatsClusterShardMetrics
        public var replication: Elastic.Elasticsearch.ClusterStatsClusterShardMetrics
        public var shards: Elastic.Elasticsearch.ClusterStatsClusterShardMetrics

        public init(
            primaries: Elastic.Elasticsearch.ClusterStatsClusterShardMetrics,
            replication: Elastic.Elasticsearch.ClusterStatsClusterShardMetrics,
            shards: Elastic.Elasticsearch.ClusterStatsClusterShardMetrics
        ) {
            self.primaries = primaries
            self.replication = replication
            self.shards = shards
        }
    }
}
