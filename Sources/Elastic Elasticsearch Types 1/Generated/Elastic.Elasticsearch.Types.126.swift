public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAllocationExplainReservedSize: Hashable, Sendable, JSON.Coded {
        public var nodeId: String
        public var path: String
        public var total: Int64
        public var shards: [String]

        public init(nodeId: String, path: String, total: Int64, shards: [String]) {
            self.nodeId = nodeId
            self.path = path
            self.total = total
            self.shards = shards
        }
    }
}
