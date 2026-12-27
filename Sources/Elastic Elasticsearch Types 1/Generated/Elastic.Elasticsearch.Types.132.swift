public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRerouteRerouteParameters: Hashable, Sendable, JSON.Coded {
        public var allowPrimary: Bool
        public var index: String
        public var node: String
        public var shard: Int64
        public var fromNode: String?
        public var toNode: String?

        public init(allowPrimary: Bool, index: String, node: String, shard: Int64, fromNode: String? = nil, toNode: String? = nil) {
            self.allowPrimary = allowPrimary
            self.index = index
            self.node = node
            self.shard = shard
            self.fromNode = fromNode
            self.toNode = toNode
        }
    }
}
