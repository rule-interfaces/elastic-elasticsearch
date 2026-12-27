public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRerouteCommandAllocateReplicaAction: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var shard: Int64
        public var node: String

        public init(index: String, shard: Int64, node: String) {
            self.index = index
            self.shard = shard
            self.node = node
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRerouteCommandAllocatePrimaryAction: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var shard: Int64
        public var node: String
        public var acceptDataLoss: Bool

        public init(index: String, shard: Int64, node: String, acceptDataLoss: Bool) {
            self.index = index
            self.shard = shard
            self.node = node
            self.acceptDataLoss = acceptDataLoss
        }
    }
}
