public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterProcessOpenFileDescriptors: Hashable, Sendable, JSON.Coded {
        public var avg: Int64
        public var max: Int64
        public var min: Int64

        public init(avg: Int64, max: Int64, min: Int64) {
            self.avg = avg
            self.max = max
            self.min = min
        }
    }
}
