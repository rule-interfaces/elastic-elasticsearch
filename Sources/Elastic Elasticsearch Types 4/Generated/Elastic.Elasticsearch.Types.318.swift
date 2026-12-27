public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFieldUsageStatsUsageStatsShards: Hashable, Sendable, JSON.Coded {
        public var routing: Elastic.Elasticsearch.IndicesStatsShardRouting
        public var stats: Elastic.Elasticsearch.IndicesFieldUsageStatsShardsStats
        public var trackingId: String
        public var trackingStartedAtMillis: Int64

        public init(routing: Elastic.Elasticsearch.IndicesStatsShardRouting, stats: Elastic.Elasticsearch.IndicesFieldUsageStatsShardsStats, trackingId: String, trackingStartedAtMillis: Int64) {
            self.routing = routing
            self.stats = stats
            self.trackingId = trackingId
            self.trackingStartedAtMillis = trackingStartedAtMillis
        }
    }
}
