public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreStats: Hashable, Sendable, JSON.Coded {
        public var sizeInBytes: Int64
        public var reservedInBytes: Int64
        public var size: Elastic.Elasticsearch.ByteSize?
        public var reserved: Elastic.Elasticsearch.ByteSize?
        public var totalDataSetSize: Elastic.Elasticsearch.ByteSize?
        public var totalDataSetSizeInBytes: Int64?

        public init(
            sizeInBytes: Int64,
            reservedInBytes: Int64,
            size: Elastic.Elasticsearch.ByteSize? = nil,
            reserved: Elastic.Elasticsearch.ByteSize? = nil,
            totalDataSetSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalDataSetSizeInBytes: Int64? = nil
        ) {
            self.sizeInBytes = sizeInBytes
            self.reservedInBytes = reservedInBytes
            self.size = size
            self.reserved = reserved
            self.totalDataSetSize = totalDataSetSize
            self.totalDataSetSizeInBytes = totalDataSetSizeInBytes
        }
    }
}
