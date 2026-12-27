public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCompositeAggregate: Hashable, Sendable, JSON.Coded {
        public var buckets: Elastic.Elasticsearch.AggregationsBucketsCompositeBucket
        public var meta: [String: JSON]?
        public var afterKey: [String: Elastic.Elasticsearch.FieldValue]?

        public init(buckets: Elastic.Elasticsearch.AggregationsBucketsCompositeBucket, meta: [String: JSON]? = nil, afterKey: [String: Elastic.Elasticsearch.FieldValue]? = nil) {
            self.buckets = buckets
            self.meta = meta
            self.afterKey = afterKey
        }
    }
}
