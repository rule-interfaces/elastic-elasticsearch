public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrStatsAutoFollowStats: Hashable, Sendable, JSON.Coded {
        public var autoFollowedClusters: [Elastic.Elasticsearch.CcrStatsAutoFollowedCluster]
        public var numberOfFailedFollowIndices: Int64
        public var numberOfFailedRemoteClusterStateRequests: Int64
        public var numberOfSuccessfulFollowIndices: Int64
        public var recentAutoFollowErrors: [Elastic.Elasticsearch.ErrorCause]

        public init(
            autoFollowedClusters: [Elastic.Elasticsearch.CcrStatsAutoFollowedCluster],
            numberOfFailedFollowIndices: Int64,
            numberOfFailedRemoteClusterStateRequests: Int64,
            numberOfSuccessfulFollowIndices: Int64,
            recentAutoFollowErrors: [Elastic.Elasticsearch.ErrorCause]
        ) {
            self.autoFollowedClusters = autoFollowedClusters
            self.numberOfFailedFollowIndices = numberOfFailedFollowIndices
            self.numberOfFailedRemoteClusterStateRequests = numberOfFailedRemoteClusterStateRequests
            self.numberOfSuccessfulFollowIndices = numberOfSuccessfulFollowIndices
            self.recentAutoFollowErrors = recentAutoFollowErrors
        }
    }
}
