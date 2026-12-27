public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotShardsStats: Hashable, Sendable, JSON.Coded {
        public var done: Int64
        public var failed: Int64
        public var finalizing: Int64
        public var initializing: Int64
        public var started: Int64
        public var total: Int64

        public init(done: Int64, failed: Int64, finalizing: Int64, initializing: Int64, started: Int64, total: Int64) {
            self.done = done
            self.failed = failed
            self.finalizing = finalizing
            self.initializing = initializing
            self.started = started
            self.total = total
        }
    }
}
