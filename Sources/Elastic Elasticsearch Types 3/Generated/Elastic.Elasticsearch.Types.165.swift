public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedSearchFailure: Hashable, Sendable, JSON.Coded {
        public var reason: Elastic.Elasticsearch.ErrorCause
        public var status: Int64
        public var index: String?
        public var node: String?
        public var shard: Int64?

        public init(reason: Elastic.Elasticsearch.ErrorCause, status: Int64, index: String? = nil, node: String? = nil, shard: Int64? = nil) {
            self.reason = reason
            self.status = status
            self.index = index
            self.node = node
            self.shard = shard
        }
    }
}
