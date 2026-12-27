public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterJvm: Hashable, Sendable, JSON.Coded {
        public var maxUptimeInMillis: Int64
        public var mem: Elastic.Elasticsearch.ClusterStatsClusterJvmMemory
        public var threads: Int64
        public var versions: [Elastic.Elasticsearch.ClusterStatsClusterJvmVersion]
        public var maxUptime: Elastic.Elasticsearch.Duration?

        public init(
            maxUptimeInMillis: Int64,
            mem: Elastic.Elasticsearch.ClusterStatsClusterJvmMemory,
            threads: Int64,
            versions: [Elastic.Elasticsearch.ClusterStatsClusterJvmVersion],
            maxUptime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.maxUptimeInMillis = maxUptimeInMillis
            self.mem = mem
            self.threads = threads
            self.versions = versions
            self.maxUptime = maxUptime
        }
    }
}
