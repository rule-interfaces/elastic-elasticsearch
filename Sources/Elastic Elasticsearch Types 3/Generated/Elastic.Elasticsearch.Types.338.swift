public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeThreadPoolInfo: Hashable, Sendable, JSON.Coded {
        public var queueSize: Int64
        public var type: String
        public var core: Int64?
        public var keepAlive: Elastic.Elasticsearch.Duration?
        public var max: Int64?
        public var size: Int64?

        public init(queueSize: Int64, type: String, core: Int64? = nil, keepAlive: Elastic.Elasticsearch.Duration? = nil, max: Int64? = nil, size: Int64? = nil) {
            self.queueSize = queueSize
            self.type = type
            self.core = core
            self.keepAlive = keepAlive
            self.max = max
            self.size = size
        }
    }
}
