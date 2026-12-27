public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamLifecycleRolloverConditions: Hashable, Sendable, JSON.Coded {
        public var minAge: Elastic.Elasticsearch.Duration?
        public var maxAge: String?
        public var minDocs: Int64?
        public var maxDocs: Int64?
        public var minSize: Elastic.Elasticsearch.ByteSize?
        public var maxSize: Elastic.Elasticsearch.ByteSize?
        public var minPrimaryShardSize: Elastic.Elasticsearch.ByteSize?
        public var maxPrimaryShardSize: Elastic.Elasticsearch.ByteSize?
        public var minPrimaryShardDocs: Int64?
        public var maxPrimaryShardDocs: Int64?

        public init(
            minAge: Elastic.Elasticsearch.Duration? = nil,
            maxAge: String? = nil,
            minDocs: Int64? = nil,
            maxDocs: Int64? = nil,
            minSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxSize: Elastic.Elasticsearch.ByteSize? = nil,
            minPrimaryShardSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxPrimaryShardSize: Elastic.Elasticsearch.ByteSize? = nil,
            minPrimaryShardDocs: Int64? = nil,
            maxPrimaryShardDocs: Int64? = nil
        ) {
            self.minAge = minAge
            self.maxAge = maxAge
            self.minDocs = minDocs
            self.maxDocs = maxDocs
            self.minSize = minSize
            self.maxSize = maxSize
            self.minPrimaryShardSize = minPrimaryShardSize
            self.maxPrimaryShardSize = maxPrimaryShardSize
            self.minPrimaryShardDocs = minPrimaryShardDocs
            self.maxPrimaryShardDocs = maxPrimaryShardDocs
        }
    }
}
