public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportShardsCapacityIndicatorTierDetail: Hashable, Sendable, JSON.Coded {
        public var maxShardsInCluster: Int64
        public var currentUsedShards: Int64?

        public init(maxShardsInCluster: Int64, currentUsedShards: Int64? = nil) {
            self.maxShardsInCluster = maxShardsInCluster
            self.currentUsedShards = currentUsedShards
        }
    }
}
