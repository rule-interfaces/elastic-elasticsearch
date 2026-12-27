public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotRepositoryAnalyzeReadBlobDetails: Hashable, Sendable, JSON.Coded {
        public var firstByteTimeNanos: Int64
        public var found: Bool
        public var node: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeSnapshotNodeInfo
        public var beforeWriteComplete: Bool?
        public var elapsed: Elastic.Elasticsearch.Duration?
        public var elapsedNanos: Int64?
        public var firstByteTime: Elastic.Elasticsearch.Duration?
        public var throttled: Elastic.Elasticsearch.Duration?
        public var throttledNanos: Int64?

        public init(
            firstByteTimeNanos: Int64,
            found: Bool,
            node: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeSnapshotNodeInfo,
            beforeWriteComplete: Bool? = nil,
            elapsed: Elastic.Elasticsearch.Duration? = nil,
            elapsedNanos: Int64? = nil,
            firstByteTime: Elastic.Elasticsearch.Duration? = nil,
            throttled: Elastic.Elasticsearch.Duration? = nil,
            throttledNanos: Int64? = nil
        ) {
            self.firstByteTimeNanos = firstByteTimeNanos
            self.found = found
            self.node = node
            self.beforeWriteComplete = beforeWriteComplete
            self.elapsed = elapsed
            self.elapsedNanos = elapsedNanos
            self.firstByteTime = firstByteTime
            self.throttled = throttled
            self.throttledNanos = throttledNanos
        }
    }
}
