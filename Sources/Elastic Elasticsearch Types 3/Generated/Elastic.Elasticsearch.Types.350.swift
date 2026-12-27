public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetTransformStatsCheckpointStats: Hashable, Sendable, JSON.Coded {
        public var checkpoint: Int64
        public var checkpointProgress: Elastic.Elasticsearch.TransformGetTransformStatsTransformProgress?
        public var timestamp: Elastic.Elasticsearch.DateTime?
        public var timestampMillis: Int64?
        public var timeUpperBound: Elastic.Elasticsearch.DateTime?
        public var timeUpperBoundMillis: Int64?

        public init(
            checkpoint: Int64,
            checkpointProgress: Elastic.Elasticsearch.TransformGetTransformStatsTransformProgress? = nil,
            timestamp: Elastic.Elasticsearch.DateTime? = nil,
            timestampMillis: Int64? = nil,
            timeUpperBound: Elastic.Elasticsearch.DateTime? = nil,
            timeUpperBoundMillis: Int64? = nil
        ) {
            self.checkpoint = checkpoint
            self.checkpointProgress = checkpointProgress
            self.timestamp = timestamp
            self.timestampMillis = timestampMillis
            self.timeUpperBound = timeUpperBound
            self.timeUpperBoundMillis = timeUpperBoundMillis
        }
    }
}
