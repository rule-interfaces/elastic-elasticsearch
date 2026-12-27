public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrFollowIndexStats: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var shards: [Elastic.Elasticsearch.CcrShardStats]

        public init(index: String, shards: [Elastic.Elasticsearch.CcrShardStats]) {
            self.index = index
            self.shards = shards
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrStatsFollowStats: Hashable, Sendable, JSON.Coded {
        public var indices: [Elastic.Elasticsearch.CcrFollowIndexStats]

        public init(indices: [Elastic.Elasticsearch.CcrFollowIndexStats]) {
            self.indices = indices
        }
    }
}
