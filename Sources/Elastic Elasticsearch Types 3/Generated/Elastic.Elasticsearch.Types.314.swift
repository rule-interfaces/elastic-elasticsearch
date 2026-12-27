public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarmerStats: Hashable, Sendable, JSON.Coded {
        public var current: Int64
        public var total: Int64
        public var totalTimeInMillis: Int64
        public var totalTime: Elastic.Elasticsearch.Duration?

        public init(current: Int64, total: Int64, totalTimeInMillis: Int64, totalTime: Elastic.Elasticsearch.Duration? = nil) {
            self.current = current
            self.total = total
            self.totalTimeInMillis = totalTimeInMillis
            self.totalTime = totalTime
        }
    }
}
