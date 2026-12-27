public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRerouteCommandMoveAction: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var shard: Int64
        public var fromNode: String
        public var toNode: String

        public init(index: String, shard: Int64, fromNode: String, toNode: String) {
            self.index = index
            self.shard = shard
            self.fromNode = fromNode
            self.toNode = toNode
        }
    }
}
