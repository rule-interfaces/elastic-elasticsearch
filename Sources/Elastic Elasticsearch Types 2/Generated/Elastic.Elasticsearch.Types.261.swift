public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterProcess: Hashable, Sendable, JSON.Coded {
        public var cpu: Elastic.Elasticsearch.ClusterStatsClusterProcessCpu
        public var openFileDescriptors: Elastic.Elasticsearch.ClusterStatsClusterProcessOpenFileDescriptors

        public init(cpu: Elastic.Elasticsearch.ClusterStatsClusterProcessCpu, openFileDescriptors: Elastic.Elasticsearch.ClusterStatsClusterProcessOpenFileDescriptors) {
            self.cpu = cpu
            self.openFileDescriptors = openFileDescriptors
        }
    }
}
