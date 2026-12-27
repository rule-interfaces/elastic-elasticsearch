import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryRecoveryStatus: Hashable, Sendable, JSON.Coded {
        public var shards: [Elastic.Elasticsearch.IndicesRecoveryShardRecovery]

        public init(shards: [Elastic.Elasticsearch.IndicesRecoveryShardRecovery]) {
            self.shards = shards
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesReloadSearchAnalyzersReloadResult: Hashable, Sendable, JSON.Coded {
        public var reloadDetails: [Elastic.Elasticsearch.IndicesReloadSearchAnalyzersReloadDetails]
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(reloadDetails: [Elastic.Elasticsearch.IndicesReloadSearchAnalyzersReloadDetails], shards: Elastic.Elasticsearch.ShardStatistics) {
            self.reloadDetails = reloadDetails
            self.shards = shards
        }
    }
}
