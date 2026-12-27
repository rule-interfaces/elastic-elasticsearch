public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRolloverRolloverConditions: Hashable, Sendable, JSON.Coded {
        public var minAge: Elastic.Elasticsearch.Duration?
        public var maxAge: Elastic.Elasticsearch.Duration?
        public var maxAgeMillis: Int64?
        public var minDocs: Int64?
        public var maxDocs: Int64?
        public var maxSize: Elastic.Elasticsearch.ByteSize?
        public var maxSizeBytes: Int64?
        public var minSize: Elastic.Elasticsearch.ByteSize?
        public var minSizeBytes: Int64?
        public var maxPrimaryShardSize: Elastic.Elasticsearch.ByteSize?
        public var maxPrimaryShardSizeBytes: Int64?
        public var minPrimaryShardSize: Elastic.Elasticsearch.ByteSize?
        public var minPrimaryShardSizeBytes: Int64?
        public var maxPrimaryShardDocs: Int64?
        public var minPrimaryShardDocs: Int64?

        public init(
            minAge: Elastic.Elasticsearch.Duration? = nil,
            maxAge: Elastic.Elasticsearch.Duration? = nil,
            maxAgeMillis: Int64? = nil,
            minDocs: Int64? = nil,
            maxDocs: Int64? = nil,
            maxSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxSizeBytes: Int64? = nil,
            minSize: Elastic.Elasticsearch.ByteSize? = nil,
            minSizeBytes: Int64? = nil,
            maxPrimaryShardSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxPrimaryShardSizeBytes: Int64? = nil,
            minPrimaryShardSize: Elastic.Elasticsearch.ByteSize? = nil,
            minPrimaryShardSizeBytes: Int64? = nil,
            maxPrimaryShardDocs: Int64? = nil,
            minPrimaryShardDocs: Int64? = nil
        ) {
            self.minAge = minAge
            self.maxAge = maxAge
            self.maxAgeMillis = maxAgeMillis
            self.minDocs = minDocs
            self.maxDocs = maxDocs
            self.maxSize = maxSize
            self.maxSizeBytes = maxSizeBytes
            self.minSize = minSize
            self.minSizeBytes = minSizeBytes
            self.maxPrimaryShardSize = maxPrimaryShardSize
            self.maxPrimaryShardSizeBytes = maxPrimaryShardSizeBytes
            self.minPrimaryShardSize = minPrimaryShardSize
            self.minPrimaryShardSizeBytes = minPrimaryShardSizeBytes
            self.maxPrimaryShardDocs = maxPrimaryShardDocs
            self.minPrimaryShardDocs = minPrimaryShardDocs
        }
    }
}
