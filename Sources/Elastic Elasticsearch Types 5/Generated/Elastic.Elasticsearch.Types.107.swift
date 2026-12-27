public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsAutoDateHistogramAggregate: Hashable, Sendable, JSON.Coded {
        public var buckets: Elastic.Elasticsearch.AggregationsBucketsDateHistogramBucket
        public var interval: String
        public var meta: [String: JSON]?

        public init(buckets: Elastic.Elasticsearch.AggregationsBucketsDateHistogramBucket, interval: String, meta: [String: JSON]? = nil) {
            self.buckets = buckets
            self.interval = interval
            self.meta = meta
        }
    }
}
