public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesTransportActionMessageStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var totalSizeInBytes: Int64
        public var histogram: [Elastic.Elasticsearch.NodesTransportMessageSizeHistogramBucket]
        public var totalSize: Elastic.Elasticsearch.ByteSize?

        public init(count: Int64, totalSizeInBytes: Int64, histogram: [Elastic.Elasticsearch.NodesTransportMessageSizeHistogramBucket], totalSize: Elastic.Elasticsearch.ByteSize? = nil) {
            self.count = count
            self.totalSizeInBytes = totalSizeInBytes
            self.histogram = histogram
            self.totalSize = totalSize
        }
    }
}
