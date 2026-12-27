public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotShardsStatsSummary: Hashable, Sendable, JSON.Coded {
        public var incremental: Elastic.Elasticsearch.SnapshotShardsStatsSummaryItem
        public var total: Elastic.Elasticsearch.SnapshotShardsStatsSummaryItem
        public var startTimeInMillis: Int64
        public var timeInMillis: Int64
        public var time: Elastic.Elasticsearch.Duration?

        public init(
            incremental: Elastic.Elasticsearch.SnapshotShardsStatsSummaryItem,
            total: Elastic.Elasticsearch.SnapshotShardsStatsSummaryItem,
            startTimeInMillis: Int64,
            timeInMillis: Int64,
            time: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.incremental = incremental
            self.total = total
            self.startTimeInMillis = startTimeInMillis
            self.timeInMillis = timeInMillis
            self.time = time
        }
    }
}
