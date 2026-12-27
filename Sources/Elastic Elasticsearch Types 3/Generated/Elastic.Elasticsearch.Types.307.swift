public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlushStats: Hashable, Sendable, JSON.Coded {
        public var periodic: Int64
        public var total: Int64
        public var totalTimeInMillis: Int64
        public var totalTimeExcludingWaitingOnLockInMillis: Int64
        public var totalTime: Elastic.Elasticsearch.Duration?
        public var totalTimeExcludingWaiting: Elastic.Elasticsearch.Duration?

        public init(
            periodic: Int64,
            total: Int64,
            totalTimeInMillis: Int64,
            totalTimeExcludingWaitingOnLockInMillis: Int64,
            totalTime: Elastic.Elasticsearch.Duration? = nil,
            totalTimeExcludingWaiting: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.periodic = periodic
            self.total = total
            self.totalTimeInMillis = totalTimeInMillis
            self.totalTimeExcludingWaitingOnLockInMillis = totalTimeExcludingWaitingOnLockInMillis
            self.totalTime = totalTime
            self.totalTimeExcludingWaiting = totalTimeExcludingWaiting
        }
    }
}
