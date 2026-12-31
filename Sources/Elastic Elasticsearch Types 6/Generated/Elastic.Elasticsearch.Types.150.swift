public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformPivotGroupByContainer: Hashable, Sendable, JSON.Coded {
        public var dateHistogram: Elastic.Elasticsearch.AggregationsDateHistogramAggregation?
        public var geotileGrid: Elastic.Elasticsearch.AggregationsGeoTileGridAggregation?
        public var histogram: Elastic.Elasticsearch.AggregationsHistogramAggregation?
        public var terms: Elastic.Elasticsearch.AggregationsTermsAggregation?

        @inline(never)
        public init(
            dateHistogram: Elastic.Elasticsearch.AggregationsDateHistogramAggregation? = nil,
            geotileGrid: Elastic.Elasticsearch.AggregationsGeoTileGridAggregation? = nil,
            histogram: Elastic.Elasticsearch.AggregationsHistogramAggregation? = nil,
            terms: Elastic.Elasticsearch.AggregationsTermsAggregation? = nil
        ) {
            self.dateHistogram = dateHistogram
            self.geotileGrid = geotileGrid
            self.histogram = histogram
            self.terms = terms
        }
    }
}
