public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesClusterStateQueue: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var pending: Int64?
        public var committed: Int64?

        public init(total: Int64? = nil, pending: Int64? = nil, committed: Int64? = nil) {
            self.total = total
            self.pending = pending
            self.committed = committed
        }
    }
}
