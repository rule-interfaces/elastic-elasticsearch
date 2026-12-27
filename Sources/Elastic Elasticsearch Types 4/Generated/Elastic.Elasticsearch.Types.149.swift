import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsCCSStats: Hashable, Sendable, JSON.Coded {
        @Named("_search")
        public var search: Elastic.Elasticsearch.ClusterStatsCCSUsageStats
        public var clusters: [String: Elastic.Elasticsearch.ClusterStatsRemoteClusterInfo]?
        @Named("_esql")
        public var esql: Elastic.Elasticsearch.ClusterStatsCCSUsageStats?

        public init(
            search: Elastic.Elasticsearch.ClusterStatsCCSUsageStats,
            clusters: [String: Elastic.Elasticsearch.ClusterStatsRemoteClusterInfo]? = nil,
            esql: Elastic.Elasticsearch.ClusterStatsCCSUsageStats? = nil
        ) {
            self.search = search
            self.clusters = clusters
            self.esql = esql
        }
    }
}
