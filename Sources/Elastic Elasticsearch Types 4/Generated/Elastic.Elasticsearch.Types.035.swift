import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardsOperationResponseBase: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?

        public init(shards: Elastic.Elasticsearch.ShardStatistics? = nil) {
            self.shards = shards
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetDataLifecycleDataStreamWithLifecycle: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycleWithRollover?
        public var minimumLifecycleEnabled: Bool?

        public init(name: String, lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycleWithRollover? = nil, minimumLifecycleEnabled: Bool? = nil) {
            self.name = name
            self.lifecycle = lifecycle
            self.minimumLifecycleEnabled = minimumLifecycleEnabled
        }
    }
}
