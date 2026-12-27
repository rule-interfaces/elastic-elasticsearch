public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSnapshotShardFailure: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var reason: String
        public var shardId: Int64
        public var indexUuid: String
        public var status: String
        public var nodeId: String?

        public init(index: String, reason: String, shardId: Int64, indexUuid: String, status: String, nodeId: String? = nil) {
            self.index = index
            self.reason = reason
            self.shardId = shardId
            self.indexUuid = indexUuid
            self.status = status
            self.nodeId = nodeId
        }
    }
}
