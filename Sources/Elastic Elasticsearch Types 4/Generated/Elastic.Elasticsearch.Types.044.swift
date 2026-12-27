import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesForcemergeForceMergeResponseBody: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?
        public var task: String?

        public init(shards: Elastic.Elasticsearch.ShardStatistics? = nil, task: String? = nil) {
            self.shards = shards
            self.task = task
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesResponseBase: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?

        public init(acknowledged: Bool, shards: Elastic.Elasticsearch.ShardStatistics? = nil) {
            self.acknowledged = acknowledged
            self.shards = shards
        }
    }
}
