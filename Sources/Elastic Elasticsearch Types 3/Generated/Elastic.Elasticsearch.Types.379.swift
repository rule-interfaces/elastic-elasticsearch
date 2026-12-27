public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesProcessor: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var current: Int64?
        public var failed: Int64?
        public var time: Elastic.Elasticsearch.Duration?
        public var timeInMillis: Int64?

        public init(count: Int64? = nil, current: Int64? = nil, failed: Int64? = nil, time: Elastic.Elasticsearch.Duration? = nil, timeInMillis: Int64? = nil) {
            self.count = count
            self.current = current
            self.failed = failed
            self.time = time
            self.timeInMillis = timeInMillis
        }
    }
}
