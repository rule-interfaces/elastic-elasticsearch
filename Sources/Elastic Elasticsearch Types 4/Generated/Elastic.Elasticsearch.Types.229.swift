public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetTransformStatsCheckpointing: Hashable, Sendable, JSON.Coded {
        public var last: Elastic.Elasticsearch.TransformGetTransformStatsCheckpointStats
        public var changesLastDetectedAt: Int64?
        public var changesLastDetectedAtString: Elastic.Elasticsearch.DateTime?
        public var next: Elastic.Elasticsearch.TransformGetTransformStatsCheckpointStats?
        public var operationsBehind: Int64?
        public var lastSearchTime: Int64?
        public var lastSearchTimeString: Elastic.Elasticsearch.DateTime?

        public init(
            last: Elastic.Elasticsearch.TransformGetTransformStatsCheckpointStats,
            changesLastDetectedAt: Int64? = nil,
            changesLastDetectedAtString: Elastic.Elasticsearch.DateTime? = nil,
            next: Elastic.Elasticsearch.TransformGetTransformStatsCheckpointStats? = nil,
            operationsBehind: Int64? = nil,
            lastSearchTime: Int64? = nil,
            lastSearchTimeString: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.last = last
            self.changesLastDetectedAt = changesLastDetectedAt
            self.changesLastDetectedAtString = changesLastDetectedAtString
            self.next = next
            self.operationsBehind = operationsBehind
            self.lastSearchTime = lastSearchTime
            self.lastSearchTimeString = lastSearchTimeString
        }
    }
}
