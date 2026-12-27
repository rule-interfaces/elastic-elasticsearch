public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRerouteCommandCancelAction: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var shard: Int64
        public var node: String
        public var allowPrimary: Bool?

        public init(index: String, shard: Int64, node: String, allowPrimary: Bool? = nil) {
            self.index = index
            self.shard = shard
            self.node = node
            self.allowPrimary = allowPrimary
        }
    }
}
