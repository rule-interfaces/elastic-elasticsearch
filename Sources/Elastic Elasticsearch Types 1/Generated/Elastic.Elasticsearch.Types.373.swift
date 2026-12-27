public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterOperatingSystemName: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var name: String

        public init(count: Int64, name: String) {
            self.count = count
            self.name = name
        }
    }
}
