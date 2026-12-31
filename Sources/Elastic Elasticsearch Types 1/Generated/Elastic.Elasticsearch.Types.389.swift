public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardLease: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var retainingSeqNo: Int64
        public var timestamp: Int64
        public var source: String

        public init(id: String, retainingSeqNo: Int64, timestamp: Int64, source: String) {
            self.id = id
            self.retainingSeqNo = retainingSeqNo
            self.timestamp = timestamp
            self.source = source
        }
    }
}
