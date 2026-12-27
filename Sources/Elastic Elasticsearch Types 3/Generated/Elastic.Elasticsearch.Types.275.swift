public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentsStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var docValuesMemoryInBytes: Int64
        public var fileSizes: [String: Elastic.Elasticsearch.IndicesStatsShardFileSizeInfo]
        public var fixedBitSetMemoryInBytes: Int64
        public var indexWriterMemoryInBytes: Int64
        public var maxUnsafeAutoIdTimestamp: Int64
        public var memoryInBytes: Int64
        public var normsMemoryInBytes: Int64
        public var pointsMemoryInBytes: Int64
        public var storedFieldsMemoryInBytes: Int64
        public var termsMemoryInBytes: Int64
        public var termVectorsMemoryInBytes: Int64
        public var versionMapMemoryInBytes: Int64
        public var docValuesMemory: Elastic.Elasticsearch.ByteSize?
        public var fixedBitSet: Elastic.Elasticsearch.ByteSize?
        public var indexWriterMemory: Elastic.Elasticsearch.ByteSize?
        public var memory: Elastic.Elasticsearch.ByteSize?
        public var normsMemory: Elastic.Elasticsearch.ByteSize?
        public var pointsMemory: Elastic.Elasticsearch.ByteSize?
        public var storedFieldsMemory: Elastic.Elasticsearch.ByteSize?
        public var termsMemory: Elastic.Elasticsearch.ByteSize?
        public var termVectorsMemory: Elastic.Elasticsearch.ByteSize?
        public var versionMapMemory: Elastic.Elasticsearch.ByteSize?

        public init(
            count: Int64,
            docValuesMemoryInBytes: Int64,
            fileSizes: [String: Elastic.Elasticsearch.IndicesStatsShardFileSizeInfo],
            fixedBitSetMemoryInBytes: Int64,
            indexWriterMemoryInBytes: Int64,
            maxUnsafeAutoIdTimestamp: Int64,
            memoryInBytes: Int64,
            normsMemoryInBytes: Int64,
            pointsMemoryInBytes: Int64,
            storedFieldsMemoryInBytes: Int64,
            termsMemoryInBytes: Int64,
            termVectorsMemoryInBytes: Int64,
            versionMapMemoryInBytes: Int64,
            docValuesMemory: Elastic.Elasticsearch.ByteSize? = nil,
            fixedBitSet: Elastic.Elasticsearch.ByteSize? = nil,
            indexWriterMemory: Elastic.Elasticsearch.ByteSize? = nil,
            memory: Elastic.Elasticsearch.ByteSize? = nil,
            normsMemory: Elastic.Elasticsearch.ByteSize? = nil,
            pointsMemory: Elastic.Elasticsearch.ByteSize? = nil,
            storedFieldsMemory: Elastic.Elasticsearch.ByteSize? = nil,
            termsMemory: Elastic.Elasticsearch.ByteSize? = nil,
            termVectorsMemory: Elastic.Elasticsearch.ByteSize? = nil,
            versionMapMemory: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.count = count
            self.docValuesMemoryInBytes = docValuesMemoryInBytes
            self.fileSizes = fileSizes
            self.fixedBitSetMemoryInBytes = fixedBitSetMemoryInBytes
            self.indexWriterMemoryInBytes = indexWriterMemoryInBytes
            self.maxUnsafeAutoIdTimestamp = maxUnsafeAutoIdTimestamp
            self.memoryInBytes = memoryInBytes
            self.normsMemoryInBytes = normsMemoryInBytes
            self.pointsMemoryInBytes = pointsMemoryInBytes
            self.storedFieldsMemoryInBytes = storedFieldsMemoryInBytes
            self.termsMemoryInBytes = termsMemoryInBytes
            self.termVectorsMemoryInBytes = termVectorsMemoryInBytes
            self.versionMapMemoryInBytes = versionMapMemoryInBytes
            self.docValuesMemory = docValuesMemory
            self.fixedBitSet = fixedBitSet
            self.indexWriterMemory = indexWriterMemory
            self.memory = memory
            self.normsMemory = normsMemory
            self.pointsMemory = pointsMemory
            self.storedFieldsMemory = storedFieldsMemory
            self.termsMemory = termsMemory
            self.termVectorsMemory = termVectorsMemory
            self.versionMapMemory = versionMapMemory
        }
    }
}
