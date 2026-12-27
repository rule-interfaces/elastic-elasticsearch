public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsDateRangeAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var format: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var ranges: [Elastic.Elasticsearch.AggregationsDateRangeExpression]?
        public var timeZone: String?
        public var keyed: Bool?

        public init(
            field: String? = nil,
            format: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            ranges: [Elastic.Elasticsearch.AggregationsDateRangeExpression]? = nil,
            timeZone: String? = nil,
            keyed: Bool? = nil
        ) {
            self.field = field
            self.format = format
            self.missing = missing
            self.ranges = ranges
            self.timeZone = timeZone
            self.keyed = keyed
        }
    }
}
