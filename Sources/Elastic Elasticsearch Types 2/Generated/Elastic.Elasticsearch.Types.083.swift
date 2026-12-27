public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageCcr: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var autoFollowPatternsCount: Int64
        public var followerIndicesCount: Int64

        public init(available: Bool, enabled: Bool, autoFollowPatternsCount: Int64, followerIndicesCount: Int64) {
            self.available = available
            self.enabled = enabled
            self.autoFollowPatternsCount = autoFollowPatternsCount
            self.followerIndicesCount = followerIndicesCount
        }
    }
}
