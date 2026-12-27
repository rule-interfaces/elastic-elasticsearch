public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterShardMetrics: Hashable, Sendable, JSON.Coded {
        public var avg: Double
        public var max: Double
        public var min: Double

        public init(avg: Double, max: Double, min: Double) {
            self.avg = avg
            self.max = max
            self.min = min
        }
    }
}
