public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityQueryApiKeysApiKeyFiltersAggregation: Hashable, Sendable, JSON.Coded {
        public var filters: Elastic.Elasticsearch.AggregationsBucketsApiKeyQueryContainer?
        public var otherBucket: Bool?
        public var otherBucketKey: String?
        public var keyed: Bool?

        public init(filters: Elastic.Elasticsearch.AggregationsBucketsApiKeyQueryContainer? = nil, otherBucket: Bool? = nil, otherBucketKey: String? = nil, keyed: Bool? = nil) {
            self.filters = filters
            self.otherBucket = otherBucket
            self.otherBucketKey = otherBucketKey
            self.keyed = keyed
        }
    }
}
