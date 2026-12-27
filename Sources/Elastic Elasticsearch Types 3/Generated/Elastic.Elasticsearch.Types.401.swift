public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoJvmMemory: Hashable, Sendable, JSON.Coded {
        public var directMaxInBytes: Int64
        public var heapInitInBytes: Int64
        public var heapMaxInBytes: Int64
        public var nonHeapInitInBytes: Int64
        public var nonHeapMaxInBytes: Int64
        public var directMax: Elastic.Elasticsearch.ByteSize?
        public var heapInit: Elastic.Elasticsearch.ByteSize?
        public var heapMax: Elastic.Elasticsearch.ByteSize?
        public var nonHeapInit: Elastic.Elasticsearch.ByteSize?
        public var nonHeapMax: Elastic.Elasticsearch.ByteSize?

        public init(
            directMaxInBytes: Int64,
            heapInitInBytes: Int64,
            heapMaxInBytes: Int64,
            nonHeapInitInBytes: Int64,
            nonHeapMaxInBytes: Int64,
            directMax: Elastic.Elasticsearch.ByteSize? = nil,
            heapInit: Elastic.Elasticsearch.ByteSize? = nil,
            heapMax: Elastic.Elasticsearch.ByteSize? = nil,
            nonHeapInit: Elastic.Elasticsearch.ByteSize? = nil,
            nonHeapMax: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.directMaxInBytes = directMaxInBytes
            self.heapInitInBytes = heapInitInBytes
            self.heapMaxInBytes = heapMaxInBytes
            self.nonHeapInitInBytes = nonHeapInitInBytes
            self.nonHeapMaxInBytes = nonHeapMaxInBytes
            self.directMax = directMax
            self.heapInit = heapInit
            self.heapMax = heapMax
            self.nonHeapInit = nonHeapInit
            self.nonHeapMax = nonHeapMax
        }
    }
}
