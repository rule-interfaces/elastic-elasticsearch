public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterProcessCpu: Hashable, Sendable, JSON.Coded {
        public var percent: Int64

        public init(percent: Int64) {
            self.percent = percent
        }
    }
}
