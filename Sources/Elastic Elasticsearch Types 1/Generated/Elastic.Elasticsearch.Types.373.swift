public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterOperatingSystemPrettyName: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var prettyName: String

        public init(count: Int64, prettyName: String) {
            self.count = count
            self.prettyName = prettyName
        }
    }
}
