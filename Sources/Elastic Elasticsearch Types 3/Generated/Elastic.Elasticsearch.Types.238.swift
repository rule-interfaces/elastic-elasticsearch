public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotIndexDetails: Hashable, Sendable, JSON.Coded {
        public var shardCount: Int64
        public var sizeInBytes: Int64
        public var maxSegmentsPerShard: Int64
        public var size: Elastic.Elasticsearch.ByteSize?

        public init(shardCount: Int64, sizeInBytes: Int64, maxSegmentsPerShard: Int64, size: Elastic.Elasticsearch.ByteSize? = nil) {
            self.shardCount = shardCount
            self.sizeInBytes = sizeInBytes
            self.maxSegmentsPerShard = maxSegmentsPerShard
            self.size = size
        }
    }
}
