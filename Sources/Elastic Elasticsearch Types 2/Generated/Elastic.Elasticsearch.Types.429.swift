public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesSerializedClusterStateDetail: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var uncompressedSize: String?
        public var uncompressedSizeInBytes: Int64?
        public var compressedSize: String?
        public var compressedSizeInBytes: Int64?

        public init(count: Int64? = nil, uncompressedSize: String? = nil, uncompressedSizeInBytes: Int64? = nil, compressedSize: String? = nil, compressedSizeInBytes: Int64? = nil) {
            self.count = count
            self.uncompressedSize = uncompressedSize
            self.uncompressedSizeInBytes = uncompressedSizeInBytes
            self.compressedSize = compressedSize
            self.compressedSizeInBytes = compressedSizeInBytes
        }
    }
}
