public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnrichStatsCoordinatorStats: Hashable, Sendable, JSON.Coded {
        public var executedSearchesTotal: Int64
        public var nodeId: String
        public var queueSize: Int64
        public var remoteRequestsCurrent: Int64
        public var remoteRequestsTotal: Int64

        public init(executedSearchesTotal: Int64, nodeId: String, queueSize: Int64, remoteRequestsCurrent: Int64, remoteRequestsTotal: Int64) {
            self.executedSearchesTotal = executedSearchesTotal
            self.nodeId = nodeId
            self.queueSize = queueSize
            self.remoteRequestsCurrent = remoteRequestsCurrent
            self.remoteRequestsTotal = remoteRequestsTotal
        }
    }
}
