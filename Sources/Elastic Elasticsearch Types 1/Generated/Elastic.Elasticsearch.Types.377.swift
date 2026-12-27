public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsCCSUsageTimeValue: Hashable, Sendable, JSON.Coded {
        public var max: Int64
        public var avg: Int64
        public var p90: Int64

        public init(max: Int64, avg: Int64, p90: Int64) {
            self.max = max
            self.avg = avg
            self.p90 = p90
        }
    }
}
