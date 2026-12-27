public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshStats: Hashable, Sendable, JSON.Coded {
        public var externalTotal: Int64
        public var externalTotalTimeInMillis: Int64
        public var listeners: Int64
        public var total: Int64
        public var totalTimeInMillis: Int64
        public var externalTotalTime: Elastic.Elasticsearch.Duration?
        public var totalTime: Elastic.Elasticsearch.Duration?

        public init(
            externalTotal: Int64,
            externalTotalTimeInMillis: Int64,
            listeners: Int64,
            total: Int64,
            totalTimeInMillis: Int64,
            externalTotalTime: Elastic.Elasticsearch.Duration? = nil,
            totalTime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.externalTotal = externalTotal
            self.externalTotalTimeInMillis = externalTotalTimeInMillis
            self.listeners = listeners
            self.total = total
            self.totalTimeInMillis = totalTimeInMillis
            self.externalTotalTime = externalTotalTime
            self.totalTime = totalTime
        }
    }
}
