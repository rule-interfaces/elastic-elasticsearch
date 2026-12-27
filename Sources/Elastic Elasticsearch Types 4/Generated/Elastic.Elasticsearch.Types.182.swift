public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesShardStoresShardStoreWrapper: Hashable, Sendable, JSON.Coded {
        public var stores: [Elastic.Elasticsearch.IndicesShardStoresShardStore]

        public init(stores: [Elastic.Elasticsearch.IndicesShardStoresShardStore]) {
            self.stores = stores
        }
    }
}
