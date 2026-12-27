public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchableSnapshotsCacheStatsNode: Hashable, Sendable, JSON.Coded {
        public var sharedCache: Elastic.Elasticsearch.SearchableSnapshotsCacheStatsShared

        public init(sharedCache: Elastic.Elasticsearch.SearchableSnapshotsCacheStatsShared) {
            self.sharedCache = sharedCache
        }
    }
}
