public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterJvmMemory: Hashable, Sendable, JSON.Coded {
        public var heapMaxInBytes: Int64
        public var heapUsedInBytes: Int64
        public var heapMax: Elastic.Elasticsearch.ByteSize?
        public var heapUsed: Elastic.Elasticsearch.ByteSize?

        public init(heapMaxInBytes: Int64, heapUsedInBytes: Int64, heapMax: Elastic.Elasticsearch.ByteSize? = nil, heapUsed: Elastic.Elasticsearch.ByteSize? = nil) {
            self.heapMaxInBytes = heapMaxInBytes
            self.heapUsedInBytes = heapUsedInBytes
            self.heapMax = heapMax
            self.heapUsed = heapUsed
        }
    }
}
