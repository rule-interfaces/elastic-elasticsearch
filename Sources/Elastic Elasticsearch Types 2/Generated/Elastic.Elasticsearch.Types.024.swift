public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterPendingTasksPendingTask: Hashable, Sendable, JSON.Coded {
        public var executing: Bool
        public var insertOrder: Int64
        public var priority: String
        public var source: String
        public var timeInQueueMillis: Int64
        public var timeInQueue: Elastic.Elasticsearch.Duration?

        public init(executing: Bool, insertOrder: Int64, priority: String, source: String, timeInQueueMillis: Int64, timeInQueue: Elastic.Elasticsearch.Duration? = nil) {
            self.executing = executing
            self.insertOrder = insertOrder
            self.priority = priority
            self.source = source
            self.timeInQueueMillis = timeInQueueMillis
            self.timeInQueue = timeInQueue
        }
    }
}
