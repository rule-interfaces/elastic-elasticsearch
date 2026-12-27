public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesThreadCount: Hashable, Sendable, JSON.Coded {
        public var active: Int64?
        public var completed: Int64?
        public var largest: Int64?
        public var queue: Int64?
        public var rejected: Int64?
        public var threads: Int64?

        public init(active: Int64? = nil, completed: Int64? = nil, largest: Int64? = nil, queue: Int64? = nil, rejected: Int64? = nil, threads: Int64? = nil) {
            self.active = active
            self.completed = completed
            self.largest = largest
            self.queue = queue
            self.rejected = rejected
            self.threads = threads
        }
    }
}
