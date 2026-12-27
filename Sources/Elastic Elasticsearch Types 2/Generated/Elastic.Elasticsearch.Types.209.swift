public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageDataTierPhaseStatistics: Hashable, Sendable, JSON.Coded {
        public var nodeCount: Int64
        public var indexCount: Int64
        public var totalShardCount: Int64
        public var primaryShardCount: Int64
        public var docCount: Int64
        public var totalSizeBytes: Int64
        public var primarySizeBytes: Int64
        public var primaryShardSizeAvgBytes: Int64
        public var primaryShardSizeMedianBytes: Int64
        public var primaryShardSizeMadBytes: Int64

        public init(
            nodeCount: Int64,
            indexCount: Int64,
            totalShardCount: Int64,
            primaryShardCount: Int64,
            docCount: Int64,
            totalSizeBytes: Int64,
            primarySizeBytes: Int64,
            primaryShardSizeAvgBytes: Int64,
            primaryShardSizeMedianBytes: Int64,
            primaryShardSizeMadBytes: Int64
        ) {
            self.nodeCount = nodeCount
            self.indexCount = indexCount
            self.totalShardCount = totalShardCount
            self.primaryShardCount = primaryShardCount
            self.docCount = docCount
            self.totalSizeBytes = totalSizeBytes
            self.primarySizeBytes = primarySizeBytes
            self.primaryShardSizeAvgBytes = primaryShardSizeAvgBytes
            self.primaryShardSizeMedianBytes = primaryShardSizeMedianBytes
            self.primaryShardSizeMadBytes = primaryShardSizeMadBytes
        }
    }
}
