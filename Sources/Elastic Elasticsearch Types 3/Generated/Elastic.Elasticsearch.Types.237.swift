public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSnapshotStats: Hashable, Sendable, JSON.Coded {
        public var incremental: Elastic.Elasticsearch.SnapshotFileCountSnapshotStats
        public var startTimeInMillis: Int64
        public var timeInMillis: Int64
        public var total: Elastic.Elasticsearch.SnapshotFileCountSnapshotStats
        public var time: Elastic.Elasticsearch.Duration?

        public init(
            incremental: Elastic.Elasticsearch.SnapshotFileCountSnapshotStats,
            startTimeInMillis: Int64,
            timeInMillis: Int64,
            total: Elastic.Elasticsearch.SnapshotFileCountSnapshotStats,
            time: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.incremental = incremental
            self.startTimeInMillis = startTimeInMillis
            self.timeInMillis = timeInMillis
            self.total = total
            self.time = time
        }
    }
}
