public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionThreadPool: Hashable, Sendable, JSON.Coded {
        public var maxSize: Int64
        public var queueSize: Int64

        public init(maxSize: Int64, queueSize: Int64) {
            self.maxSize = maxSize
            self.queueSize = queueSize
        }
    }
}
