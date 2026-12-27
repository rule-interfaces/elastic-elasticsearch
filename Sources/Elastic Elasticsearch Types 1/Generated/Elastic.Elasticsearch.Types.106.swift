public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrStatsAutoFollowedCluster: Hashable, Sendable, JSON.Coded {
        public var clusterName: String
        public var lastSeenMetadataVersion: Int64
        public var timeSinceLastCheckMillis: Int64

        public init(clusterName: String, lastSeenMetadataVersion: Int64, timeSinceLastCheckMillis: Int64) {
            self.clusterName = clusterName
            self.lastSeenMetadataVersion = lastSeenMetadataVersion
            self.timeSinceLastCheckMillis = timeSinceLastCheckMillis
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCardinalityAggregate: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var meta: [String: JSON]?

        public init(value: Int64, meta: [String: JSON]? = nil) {
            self.value = value
            self.meta = meta
        }
    }
}
