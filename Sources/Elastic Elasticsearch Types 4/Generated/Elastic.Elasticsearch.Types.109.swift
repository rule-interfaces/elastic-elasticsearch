public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetTransformStatsTransformStats: Hashable, Sendable, JSON.Coded {
        public var checkpointing: Elastic.Elasticsearch.TransformGetTransformStatsCheckpointing
        public var id: String
        public var state: String
        public var stats: Elastic.Elasticsearch.TransformGetTransformStatsTransformIndexerStats
        public var health: Elastic.Elasticsearch.TransformGetTransformStatsTransformStatsHealth?
        public var node: Elastic.Elasticsearch.NodeAttributes?
        public var reason: String?

        @inline(never)
        public init(
            checkpointing: Elastic.Elasticsearch.TransformGetTransformStatsCheckpointing,
            id: String,
            state: String,
            stats: Elastic.Elasticsearch.TransformGetTransformStatsTransformIndexerStats,
            health: Elastic.Elasticsearch.TransformGetTransformStatsTransformStatsHealth? = nil,
            node: Elastic.Elasticsearch.NodeAttributes? = nil,
            reason: String? = nil
        ) {
            self.checkpointing = checkpointing
            self.id = id
            self.state = state
            self.stats = stats
            self.health = health
            self.node = node
            self.reason = reason
        }
    }
}
