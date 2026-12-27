public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesJvmMemoryStats: Hashable, Sendable, JSON.Coded {
        public var heapUsed: Elastic.Elasticsearch.ByteSize?
        public var heapUsedInBytes: Int64?
        public var heapUsedPercent: Int64?
        public var heapCommitted: Elastic.Elasticsearch.ByteSize?
        public var heapCommittedInBytes: Int64?
        public var heapMaxInBytes: Int64?
        public var heapMax: Elastic.Elasticsearch.ByteSize?
        public var nonHeapUsed: Elastic.Elasticsearch.ByteSize?
        public var nonHeapUsedInBytes: Int64?
        public var nonHeapCommitted: Elastic.Elasticsearch.ByteSize?
        public var nonHeapCommittedInBytes: Int64?
        public var pools: [String: Elastic.Elasticsearch.NodesPool]?

        public init(
            heapUsed: Elastic.Elasticsearch.ByteSize? = nil,
            heapUsedInBytes: Int64? = nil,
            heapUsedPercent: Int64? = nil,
            heapCommitted: Elastic.Elasticsearch.ByteSize? = nil,
            heapCommittedInBytes: Int64? = nil,
            heapMaxInBytes: Int64? = nil,
            heapMax: Elastic.Elasticsearch.ByteSize? = nil,
            nonHeapUsed: Elastic.Elasticsearch.ByteSize? = nil,
            nonHeapUsedInBytes: Int64? = nil,
            nonHeapCommitted: Elastic.Elasticsearch.ByteSize? = nil,
            nonHeapCommittedInBytes: Int64? = nil,
            pools: [String: Elastic.Elasticsearch.NodesPool]? = nil
        ) {
            self.heapUsed = heapUsed
            self.heapUsedInBytes = heapUsedInBytes
            self.heapUsedPercent = heapUsedPercent
            self.heapCommitted = heapCommitted
            self.heapCommittedInBytes = heapCommittedInBytes
            self.heapMaxInBytes = heapMaxInBytes
            self.heapMax = heapMax
            self.nonHeapUsed = nonHeapUsed
            self.nonHeapUsedInBytes = nonHeapUsedInBytes
            self.nonHeapCommitted = nonHeapCommitted
            self.nonHeapCommittedInBytes = nonHeapCommittedInBytes
            self.pools = pools
        }
    }
}
