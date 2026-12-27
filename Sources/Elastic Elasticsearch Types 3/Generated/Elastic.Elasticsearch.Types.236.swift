public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchableSnapshotsCacheStatsShared: Hashable, Sendable, JSON.Coded {
        public var reads: Int64
        public var bytesReadInBytes: Elastic.Elasticsearch.ByteSize
        public var writes: Int64
        public var bytesWrittenInBytes: Elastic.Elasticsearch.ByteSize
        public var evictions: Int64
        public var numRegions: Int64
        public var sizeInBytes: Elastic.Elasticsearch.ByteSize
        public var regionSizeInBytes: Elastic.Elasticsearch.ByteSize

        public init(
            reads: Int64,
            bytesReadInBytes: Elastic.Elasticsearch.ByteSize,
            writes: Int64,
            bytesWrittenInBytes: Elastic.Elasticsearch.ByteSize,
            evictions: Int64,
            numRegions: Int64,
            sizeInBytes: Elastic.Elasticsearch.ByteSize,
            regionSizeInBytes: Elastic.Elasticsearch.ByteSize
        ) {
            self.reads = reads
            self.bytesReadInBytes = bytesReadInBytes
            self.writes = writes
            self.bytesWrittenInBytes = bytesWrittenInBytes
            self.evictions = evictions
            self.numRegions = numRegions
            self.sizeInBytes = sizeInBytes
            self.regionSizeInBytes = regionSizeInBytes
        }
    }
}
