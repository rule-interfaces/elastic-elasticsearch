public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterSnapshotStats: Hashable, Sendable, JSON.Coded {
        public var currentCounts: Elastic.Elasticsearch.ClusterStatsSnapshotCurrentCounts
        public var repositories: [String: Elastic.Elasticsearch.ClusterStatsPerRepositoryStats]

        public init(currentCounts: Elastic.Elasticsearch.ClusterStatsSnapshotCurrentCounts, repositories: [String: Elastic.Elasticsearch.ClusterStatsPerRepositoryStats]) {
            self.currentCounts = currentCounts
            self.repositories = repositories
        }
    }
}
