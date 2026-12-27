public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageSecurityRolesDlsBitSetCache: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var memoryInBytes: Int64
        public var hits: Int64
        public var misses: Int64
        public var evictions: Int64
        public var hitsTimeInMillis: Int64
        public var missesTimeInMillis: Int64
        public var memory: Elastic.Elasticsearch.ByteSize?

        public init(
            count: Int64,
            memoryInBytes: Int64,
            hits: Int64,
            misses: Int64,
            evictions: Int64,
            hitsTimeInMillis: Int64,
            missesTimeInMillis: Int64,
            memory: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.count = count
            self.memoryInBytes = memoryInBytes
            self.hits = hits
            self.misses = misses
            self.evictions = evictions
            self.hitsTimeInMillis = hitsTimeInMillis
            self.missesTimeInMillis = missesTimeInMillis
            self.memory = memory
        }
    }
}
