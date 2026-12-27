public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrGetAutoFollowPatternAutoFollowPatternSummary: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var remoteCluster: String
        public var leaderIndexPatterns: [String]
        public var leaderIndexExclusionPatterns: [String]
        public var maxOutstandingReadRequests: Int64
        public var followIndexPattern: String?

        public init(active: Bool, remoteCluster: String, leaderIndexPatterns: [String], leaderIndexExclusionPatterns: [String], maxOutstandingReadRequests: Int64, followIndexPattern: String? = nil) {
            self.active = active
            self.remoteCluster = remoteCluster
            self.leaderIndexPatterns = leaderIndexPatterns
            self.leaderIndexExclusionPatterns = leaderIndexExclusionPatterns
            self.maxOutstandingReadRequests = maxOutstandingReadRequests
            self.followIndexPattern = followIndexPattern
        }
    }
}
