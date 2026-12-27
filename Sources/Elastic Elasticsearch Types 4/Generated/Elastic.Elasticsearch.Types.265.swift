public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterIngest: Hashable, Sendable, JSON.Coded {
        public var numberOfPipelines: Int64
        public var processorStats: [String: Elastic.Elasticsearch.ClusterStatsClusterProcessor]

        public init(numberOfPipelines: Int64, processorStats: [String: Elastic.Elasticsearch.ClusterStatsClusterProcessor]) {
            self.numberOfPipelines = numberOfPipelines
            self.processorStats = processorStats
        }
    }
}
