public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterIndicesShards: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.ClusterStatsClusterIndicesShardsIndex?
        public var primaries: Double?
        public var replication: Double?
        public var total: Double?

        public init(index: Elastic.Elasticsearch.ClusterStatsClusterIndicesShardsIndex? = nil, primaries: Double? = nil, replication: Double? = nil, total: Double? = nil) {
            self.index = index
            self.primaries = primaries
            self.replication = replication
            self.total = total
        }
    }
}
