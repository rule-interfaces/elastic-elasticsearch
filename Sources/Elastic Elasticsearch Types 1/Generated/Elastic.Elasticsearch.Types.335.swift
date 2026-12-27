public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardSequenceNumber: Hashable, Sendable, JSON.Coded {
        public var globalCheckpoint: Int64
        public var localCheckpoint: Int64
        public var maxSeqNo: Int64

        public init(globalCheckpoint: Int64, localCheckpoint: Int64, maxSeqNo: Int64) {
            self.globalCheckpoint = globalCheckpoint
            self.localCheckpoint = localCheckpoint
            self.maxSeqNo = maxSeqNo
        }
    }
}
