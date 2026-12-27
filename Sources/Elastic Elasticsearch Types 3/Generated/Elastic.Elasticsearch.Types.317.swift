public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardRetentionLeases: Hashable, Sendable, JSON.Coded {
        public var primaryTerm: Int64
        public var version: Int64
        public var leases: [Elastic.Elasticsearch.IndicesStatsShardLease]

        public init(primaryTerm: Int64, version: Int64, leases: [Elastic.Elasticsearch.IndicesStatsShardLease]) {
            self.primaryTerm = primaryTerm
            self.version = version
            self.leases = leases
        }
    }
}
