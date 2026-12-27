public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardFileSizeInfo: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var sizeInBytes: Int64
        public var minSizeInBytes: Int64?
        public var maxSizeInBytes: Int64?
        public var averageSizeInBytes: Int64?
        public var count: Int64?

        public init(description: String, sizeInBytes: Int64, minSizeInBytes: Int64? = nil, maxSizeInBytes: Int64? = nil, averageSizeInBytes: Int64? = nil, count: Int64? = nil) {
            self.description = description
            self.sizeInBytes = sizeInBytes
            self.minSizeInBytes = minSizeInBytes
            self.maxSizeInBytes = maxSizeInBytes
            self.averageSizeInBytes = averageSizeInBytes
            self.count = count
        }
    }
}
