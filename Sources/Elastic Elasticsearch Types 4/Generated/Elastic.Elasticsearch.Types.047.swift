public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesShardStoresIndicesShardStores: Hashable, Sendable, JSON.Coded {
        public var shards: [String: Elastic.Elasticsearch.IndicesShardStoresShardStoreWrapper]

        public init(shards: [String: Elastic.Elasticsearch.IndicesShardStoresShardStoreWrapper]) {
            self.shards = shards
        }
    }
}
