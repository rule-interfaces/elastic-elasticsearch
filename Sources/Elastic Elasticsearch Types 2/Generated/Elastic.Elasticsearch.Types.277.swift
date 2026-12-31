public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestCacheStats: Hashable, Sendable, JSON.Coded {
        public var evictions: Int64
        public var hitCount: Int64
        public var memorySizeInBytes: Int64
        public var missCount: Int64
        public var memorySize: String?

        public init(evictions: Int64, hitCount: Int64, memorySizeInBytes: Int64, missCount: Int64, memorySize: String? = nil) {
            self.evictions = evictions
            self.hitCount = hitCount
            self.memorySizeInBytes = memorySizeInBytes
            self.missCount = missCount
            self.memorySize = memorySize
        }
    }
}
