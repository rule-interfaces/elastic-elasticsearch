public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsRareTermsAggregation: Hashable, Sendable, JSON.Coded {
        public var exclude: Elastic.Elasticsearch.AggregationsTermsExclude?
        public var field: String?
        public var include: Elastic.Elasticsearch.AggregationsTermsInclude?
        public var maxDocCount: Int64?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var precision: Double?
        public var valueType: String?

        public init(
            exclude: Elastic.Elasticsearch.AggregationsTermsExclude? = nil,
            field: String? = nil,
            include: Elastic.Elasticsearch.AggregationsTermsInclude? = nil,
            maxDocCount: Int64? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            precision: Double? = nil,
            valueType: String? = nil
        ) {
            self.exclude = exclude
            self.field = field
            self.include = include
            self.maxDocCount = maxDocCount
            self.missing = missing
            self.precision = precision
            self.valueType = valueType
        }
    }
}
