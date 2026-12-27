public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsSignificantStringTermsAggregate: Hashable, Sendable, JSON.Coded {
        public var buckets: Elastic.Elasticsearch.AggregationsBucketsSignificantStringTermsBucket
        public var meta: [String: JSON]?
        public var bgCount: Int64?
        public var docCount: Int64?

        public init(buckets: Elastic.Elasticsearch.AggregationsBucketsSignificantStringTermsBucket, meta: [String: JSON]? = nil, bgCount: Int64? = nil, docCount: Int64? = nil) {
            self.buckets = buckets
            self.meta = meta
            self.bgCount = bgCount
            self.docCount = docCount
        }
    }
}
