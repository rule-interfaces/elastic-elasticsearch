public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsCCSUsageClusterStats: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var skipped: Int64
        public var took: Elastic.Elasticsearch.ClusterStatsCCSUsageTimeValue

        public init(total: Int64, skipped: Int64, took: Elastic.Elasticsearch.ClusterStatsCCSUsageTimeValue) {
            self.total = total
            self.skipped = skipped
            self.took = took
        }
    }
}
