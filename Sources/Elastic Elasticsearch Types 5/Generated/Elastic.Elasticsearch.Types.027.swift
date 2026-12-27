import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFieldUsageStatsFieldsUsageBody: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        @Rest
        public var additional: [String: Elastic.Elasticsearch.IndicesFieldUsageStatsUsageStatsIndex]

        public init(shards: Elastic.Elasticsearch.ShardStatistics, additional: [String: Elastic.Elasticsearch.IndicesFieldUsageStatsUsageStatsIndex] = [:]) {
            self.shards = shards
            self.additional = additional
        }
    }
}
