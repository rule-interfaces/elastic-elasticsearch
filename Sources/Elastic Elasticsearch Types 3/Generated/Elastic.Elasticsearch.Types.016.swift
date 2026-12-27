public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardFailure: Hashable, Sendable, JSON.Coded {
        public var reason: Elastic.Elasticsearch.ErrorCause
        public var index: String?
        public var node: String?
        public var shard: Int64?
        public var status: String?
        public var primary: Bool?

        public init(reason: Elastic.Elasticsearch.ErrorCause, index: String? = nil, node: String? = nil, shard: Int64? = nil, status: String? = nil, primary: Bool? = nil) {
            self.reason = reason
            self.index = index
            self.node = node
            self.shard = shard
            self.status = status
            self.primary = primary
        }
    }
}
