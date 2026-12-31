public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityQueryApiKeysApiKeyAggregationContainer: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregationContainer]?
        public var meta: [String: JSON]?
        public var cardinality: Elastic.Elasticsearch.AggregationsCardinalityAggregation?
        public var composite: Elastic.Elasticsearch.AggregationsCompositeAggregation?
        public var dateRange: Elastic.Elasticsearch.AggregationsDateRangeAggregation?
        public var filter: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyQueryContainer?
        public var filters: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyFiltersAggregation?
        public var missing: Elastic.Elasticsearch.AggregationsMissingAggregation?
        public var range: Elastic.Elasticsearch.AggregationsRangeAggregation?
        public var terms: Elastic.Elasticsearch.AggregationsTermsAggregation?
        public var valueCount: Elastic.Elasticsearch.AggregationsValueCountAggregation?

        @inline(never)
        public init(
            aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregationContainer]? = nil,
            meta: [String: JSON]? = nil,
            cardinality: Elastic.Elasticsearch.AggregationsCardinalityAggregation? = nil,
            composite: Elastic.Elasticsearch.AggregationsCompositeAggregation? = nil,
            dateRange: Elastic.Elasticsearch.AggregationsDateRangeAggregation? = nil,
            filter: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyQueryContainer? = nil,
            filters: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyFiltersAggregation? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissingAggregation? = nil,
            range: Elastic.Elasticsearch.AggregationsRangeAggregation? = nil,
            terms: Elastic.Elasticsearch.AggregationsTermsAggregation? = nil,
            valueCount: Elastic.Elasticsearch.AggregationsValueCountAggregation? = nil
        ) {
            self.aggregations = aggregations
            self.meta = meta
            self.cardinality = cardinality
            self.composite = composite
            self.dateRange = dateRange
            self.filter = filter
            self.filters = filters
            self.missing = missing
            self.range = range
            self.terms = terms
            self.valueCount = valueCount
        }
    }
}
