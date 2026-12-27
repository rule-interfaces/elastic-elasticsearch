public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCompositeAggregationSource: Hashable, Sendable, JSON.Coded {
        public var terms: Elastic.Elasticsearch.AggregationsCompositeTermsAggregation?
        public var histogram: Elastic.Elasticsearch.AggregationsCompositeHistogramAggregation?
        public var dateHistogram: Elastic.Elasticsearch.AggregationsCompositeDateHistogramAggregation?
        public var geotileGrid: Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation?

        public init(
            terms: Elastic.Elasticsearch.AggregationsCompositeTermsAggregation? = nil,
            histogram: Elastic.Elasticsearch.AggregationsCompositeHistogramAggregation? = nil,
            dateHistogram: Elastic.Elasticsearch.AggregationsCompositeDateHistogramAggregation? = nil,
            geotileGrid: Elastic.Elasticsearch.AggregationsCompositeGeoTileGridAggregation? = nil
        ) {
            self.terms = terms
            self.histogram = histogram
            self.dateHistogram = dateHistogram
            self.geotileGrid = geotileGrid
        }
    }
}
