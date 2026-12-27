public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterProcessor: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var current: Int64
        public var failed: Int64
        public var timeInMillis: Int64
        public var time: Elastic.Elasticsearch.Duration?

        public init(count: Int64, current: Int64, failed: Int64, timeInMillis: Int64, time: Elastic.Elasticsearch.Duration? = nil) {
            self.count = count
            self.current = current
            self.failed = failed
            self.timeInMillis = timeInMillis
            self.time = time
        }
    }
}
