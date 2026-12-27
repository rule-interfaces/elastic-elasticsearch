public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmShrinkAction: Hashable, Sendable, JSON.Coded {
        public var numberOfShards: Int64?
        public var maxPrimaryShardSize: Elastic.Elasticsearch.ByteSize?
        public var allowWriteAfterShrink: Bool?

        public init(numberOfShards: Int64? = nil, maxPrimaryShardSize: Elastic.Elasticsearch.ByteSize? = nil, allowWriteAfterShrink: Bool? = nil) {
            self.numberOfShards = numberOfShards
            self.maxPrimaryShardSize = maxPrimaryShardSize
            self.allowWriteAfterShrink = allowWriteAfterShrink
        }
    }
}
