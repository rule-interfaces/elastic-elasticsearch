public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsIpRangeAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var ranges: [Elastic.Elasticsearch.AggregationsIpRangeAggregationRange]?

        public init(field: String? = nil, ranges: [Elastic.Elasticsearch.AggregationsIpRangeAggregationRange]? = nil) {
            self.field = field
            self.ranges = ranges
        }
    }
}
