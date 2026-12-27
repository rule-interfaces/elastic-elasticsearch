public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmRolloverAction: Hashable, Sendable, JSON.Coded {
        public var maxSize: Elastic.Elasticsearch.ByteSize?
        public var maxPrimaryShardSize: Elastic.Elasticsearch.ByteSize?
        public var maxAge: Elastic.Elasticsearch.Duration?
        public var maxDocs: Int64?
        public var maxPrimaryShardDocs: Int64?
        public var minSize: Elastic.Elasticsearch.ByteSize?
        public var minPrimaryShardSize: Elastic.Elasticsearch.ByteSize?
        public var minAge: Elastic.Elasticsearch.Duration?
        public var minDocs: Int64?
        public var minPrimaryShardDocs: Int64?

        public init(
            maxSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxPrimaryShardSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxAge: Elastic.Elasticsearch.Duration? = nil,
            maxDocs: Int64? = nil,
            maxPrimaryShardDocs: Int64? = nil,
            minSize: Elastic.Elasticsearch.ByteSize? = nil,
            minPrimaryShardSize: Elastic.Elasticsearch.ByteSize? = nil,
            minAge: Elastic.Elasticsearch.Duration? = nil,
            minDocs: Int64? = nil,
            minPrimaryShardDocs: Int64? = nil
        ) {
            self.maxSize = maxSize
            self.maxPrimaryShardSize = maxPrimaryShardSize
            self.maxAge = maxAge
            self.maxDocs = maxDocs
            self.maxPrimaryShardDocs = maxPrimaryShardDocs
            self.minSize = minSize
            self.minPrimaryShardSize = minPrimaryShardSize
            self.minAge = minAge
            self.minDocs = minDocs
            self.minPrimaryShardDocs = minPrimaryShardDocs
        }
    }
}
