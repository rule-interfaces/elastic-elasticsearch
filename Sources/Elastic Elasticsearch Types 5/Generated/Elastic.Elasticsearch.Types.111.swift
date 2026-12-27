public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsDoubleTermsAggregate: Hashable, Sendable, JSON.Coded {
        public var buckets: Elastic.Elasticsearch.AggregationsBucketsDoubleTermsBucket
        public var meta: [String: JSON]?
        public var docCountErrorUpperBound: Int64?
        public var sumOtherDocCount: Int64?

        public init(buckets: Elastic.Elasticsearch.AggregationsBucketsDoubleTermsBucket, meta: [String: JSON]? = nil, docCountErrorUpperBound: Int64? = nil, sumOtherDocCount: Int64? = nil) {
            self.buckets = buckets
            self.meta = meta
            self.docCountErrorUpperBound = docCountErrorUpperBound
            self.sumOtherDocCount = sumOtherDocCount
        }
    }
}
