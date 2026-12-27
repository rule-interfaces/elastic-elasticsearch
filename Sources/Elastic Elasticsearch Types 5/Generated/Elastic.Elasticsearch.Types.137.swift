public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsFrequentItemSetsAggregate: Hashable, Sendable, JSON.Coded {
        public var buckets: Elastic.Elasticsearch.AggregationsBucketsFrequentItemSetsBucket
        public var meta: [String: JSON]?

        public init(buckets: Elastic.Elasticsearch.AggregationsBucketsFrequentItemSetsBucket, meta: [String: JSON]? = nil) {
            self.buckets = buckets
            self.meta = meta
        }
    }
}
