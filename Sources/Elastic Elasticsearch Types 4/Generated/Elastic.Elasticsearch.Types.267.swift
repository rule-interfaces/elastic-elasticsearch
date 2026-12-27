public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterOperatingSystem: Hashable, Sendable, JSON.Coded {
        public var allocatedProcessors: Int64
        public var availableProcessors: Int64
        public var mem: Elastic.Elasticsearch.ClusterStatsOperatingSystemMemoryInfo
        public var names: [Elastic.Elasticsearch.ClusterStatsClusterOperatingSystemName]
        public var prettyNames: [Elastic.Elasticsearch.ClusterStatsClusterOperatingSystemPrettyName]
        public var architectures: [Elastic.Elasticsearch.ClusterStatsClusterOperatingSystemArchitecture]?

        public init(
            allocatedProcessors: Int64,
            availableProcessors: Int64,
            mem: Elastic.Elasticsearch.ClusterStatsOperatingSystemMemoryInfo,
            names: [Elastic.Elasticsearch.ClusterStatsClusterOperatingSystemName],
            prettyNames: [Elastic.Elasticsearch.ClusterStatsClusterOperatingSystemPrettyName],
            architectures: [Elastic.Elasticsearch.ClusterStatsClusterOperatingSystemArchitecture]? = nil
        ) {
            self.allocatedProcessors = allocatedProcessors
            self.availableProcessors = availableProcessors
            self.mem = mem
            self.names = names
            self.prettyNames = prettyNames
            self.architectures = architectures
        }
    }
}
