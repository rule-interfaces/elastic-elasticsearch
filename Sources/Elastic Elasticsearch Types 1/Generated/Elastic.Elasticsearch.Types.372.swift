public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterOperatingSystemArchitecture: Hashable, Sendable, JSON.Coded {
        public var arch: String
        public var count: Int64

        public init(arch: String, count: Int64) {
            self.arch = arch
            self.count = count
        }
    }
}
