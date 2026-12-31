public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkStats: Hashable, Sendable, JSON.Coded {
        public var totalOperations: Int64
        public var totalTimeInMillis: Int64
        public var totalSizeInBytes: Int64
        public var avgTimeInMillis: Int64
        public var avgSizeInBytes: Int64
        public var totalTime: Elastic.Elasticsearch.Duration?
        public var totalSize: Elastic.Elasticsearch.ByteSize?
        public var avgTime: Elastic.Elasticsearch.Duration?
        public var avgSize: Elastic.Elasticsearch.ByteSize?

        public init(
            totalOperations: Int64,
            totalTimeInMillis: Int64,
            totalSizeInBytes: Int64,
            avgTimeInMillis: Int64,
            avgSizeInBytes: Int64,
            totalTime: Elastic.Elasticsearch.Duration? = nil,
            totalSize: Elastic.Elasticsearch.ByteSize? = nil,
            avgTime: Elastic.Elasticsearch.Duration? = nil,
            avgSize: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.totalOperations = totalOperations
            self.totalTimeInMillis = totalTimeInMillis
            self.totalSizeInBytes = totalSizeInBytes
            self.avgTimeInMillis = avgTimeInMillis
            self.avgSizeInBytes = avgSizeInBytes
            self.totalTime = totalTime
            self.totalSize = totalSize
            self.avgTime = avgTime
            self.avgSize = avgSize
        }
    }
}
