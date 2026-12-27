public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardQueryCache: Hashable, Sendable, JSON.Coded {
        public var cacheCount: Int64
        public var cacheSize: Int64
        public var evictions: Int64
        public var hitCount: Int64
        public var memorySizeInBytes: Int64
        public var missCount: Int64
        public var totalCount: Int64
        public var memorySize: Elastic.Elasticsearch.ByteSize?

        public init(
            cacheCount: Int64,
            cacheSize: Int64,
            evictions: Int64,
            hitCount: Int64,
            memorySizeInBytes: Int64,
            missCount: Int64,
            totalCount: Int64,
            memorySize: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.cacheCount = cacheCount
            self.cacheSize = cacheSize
            self.evictions = evictions
            self.hitCount = hitCount
            self.memorySizeInBytes = memorySizeInBytes
            self.missCount = missCount
            self.totalCount = totalCount
            self.memorySize = memorySize
        }
    }
}
