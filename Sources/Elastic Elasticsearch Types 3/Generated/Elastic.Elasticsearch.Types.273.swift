public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var totalSizeInBytes: Int64
        public var deleted: Int64?
        public var totalSize: Elastic.Elasticsearch.ByteSize?

        public init(count: Int64, totalSizeInBytes: Int64, deleted: Int64? = nil, totalSize: Elastic.Elasticsearch.ByteSize? = nil) {
            self.count = count
            self.totalSizeInBytes = totalSizeInBytes
            self.deleted = deleted
            self.totalSize = totalSize
        }
    }
}
