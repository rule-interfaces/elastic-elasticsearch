public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnrichStatsCacheStats: Hashable, Sendable, JSON.Coded {
        public var nodeId: String
        public var count: Int64
        public var hits: Int64
        public var hitsTimeInMillis: Int64
        public var misses: Int64
        public var missesTimeInMillis: Int64
        public var evictions: Int64
        public var sizeInBytes: Int64

        public init(nodeId: String, count: Int64, hits: Int64, hitsTimeInMillis: Int64, misses: Int64, missesTimeInMillis: Int64, evictions: Int64, sizeInBytes: Int64) {
            self.nodeId = nodeId
            self.count = count
            self.hits = hits
            self.hitsTimeInMillis = hitsTimeInMillis
            self.misses = misses
            self.missesTimeInMillis = missesTimeInMillis
            self.evictions = evictions
            self.sizeInBytes = sizeInBytes
        }
    }
}
