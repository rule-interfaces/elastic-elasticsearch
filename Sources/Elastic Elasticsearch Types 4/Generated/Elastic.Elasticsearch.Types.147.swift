public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterNodes: Hashable, Sendable, JSON.Coded {
        public var count: Elastic.Elasticsearch.ClusterStatsClusterNodeCount
        public var discoveryTypes: [String: Int64]
        public var fs: Elastic.Elasticsearch.ClusterStatsClusterFileSystem
        public var indexingPressure: Elastic.Elasticsearch.ClusterStatsIndexingPressure
        public var ingest: Elastic.Elasticsearch.ClusterStatsClusterIngest
        public var jvm: Elastic.Elasticsearch.ClusterStatsClusterJvm
        public var networkTypes: Elastic.Elasticsearch.ClusterStatsClusterNetworkTypes
        public var os: Elastic.Elasticsearch.ClusterStatsClusterOperatingSystem
        public var packagingTypes: [Elastic.Elasticsearch.ClusterStatsNodePackagingType]
        public var plugins: [Elastic.Elasticsearch.PluginStats]
        public var process: Elastic.Elasticsearch.ClusterStatsClusterProcess
        public var versions: [String]

        @inline(never)
        public init(
            count: Elastic.Elasticsearch.ClusterStatsClusterNodeCount,
            discoveryTypes: [String: Int64],
            fs: Elastic.Elasticsearch.ClusterStatsClusterFileSystem,
            indexingPressure: Elastic.Elasticsearch.ClusterStatsIndexingPressure,
            ingest: Elastic.Elasticsearch.ClusterStatsClusterIngest,
            jvm: Elastic.Elasticsearch.ClusterStatsClusterJvm,
            networkTypes: Elastic.Elasticsearch.ClusterStatsClusterNetworkTypes,
            os: Elastic.Elasticsearch.ClusterStatsClusterOperatingSystem,
            packagingTypes: [Elastic.Elasticsearch.ClusterStatsNodePackagingType],
            plugins: [Elastic.Elasticsearch.PluginStats],
            process: Elastic.Elasticsearch.ClusterStatsClusterProcess,
            versions: [String]
        ) {
            self.count = count
            self.discoveryTypes = discoveryTypes
            self.fs = fs
            self.indexingPressure = indexingPressure
            self.ingest = ingest
            self.jvm = jvm
            self.networkTypes = networkTypes
            self.os = os
            self.packagingTypes = packagingTypes
            self.plugins = plugins
            self.process = process
            self.versions = versions
        }
    }
}
