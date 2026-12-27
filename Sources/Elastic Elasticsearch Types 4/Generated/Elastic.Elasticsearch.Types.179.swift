public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexingSlowlogTresholds: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.IndicesSlowlogTresholdLevels?

        public init(index: Elastic.Elasticsearch.IndicesSlowlogTresholdLevels? = nil) {
            self.index = index
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFieldUsageStatsUsageStatsIndex: Hashable, Sendable, JSON.Coded {
        public var shards: [Elastic.Elasticsearch.IndicesFieldUsageStatsUsageStatsShards]

        public init(shards: [Elastic.Elasticsearch.IndicesFieldUsageStatsUsageStatsShards]) {
            self.shards = shards
        }
    }
}
