public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamsStatsDataStreamsStatsItem: Hashable, Sendable, JSON.Coded {
        public var backingIndices: Int64
        public var dataStream: String
        public var maximumTimestamp: Int64
        public var storeSizeBytes: Int64
        public var storeSize: Elastic.Elasticsearch.ByteSize?

        public init(backingIndices: Int64, dataStream: String, maximumTimestamp: Int64, storeSizeBytes: Int64, storeSize: Elastic.Elasticsearch.ByteSize? = nil) {
            self.backingIndices = backingIndices
            self.dataStream = dataStream
            self.maximumTimestamp = maximumTimestamp
            self.storeSizeBytes = storeSizeBytes
            self.storeSize = storeSize
        }
    }
}
