public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsChangePointAggregate: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.AggregationsChangeType
        public var meta: [String: JSON]?
        public var bucket: Elastic.Elasticsearch.AggregationsChangePointBucket?

        public init(type: Elastic.Elasticsearch.AggregationsChangeType, meta: [String: JSON]? = nil, bucket: Elastic.Elasticsearch.AggregationsChangePointBucket? = nil) {
            self.type = type
            self.meta = meta
            self.bucket = bucket
        }
    }
}
