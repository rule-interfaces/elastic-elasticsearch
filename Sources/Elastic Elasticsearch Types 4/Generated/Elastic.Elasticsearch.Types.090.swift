public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGroupings: Hashable, Sendable, JSON.Coded {
        public var dateHistogram: Elastic.Elasticsearch.RollupDateHistogramGrouping
        public var histogram: Elastic.Elasticsearch.RollupHistogramGrouping?
        public var terms: Elastic.Elasticsearch.RollupTermsGrouping?

        public init(
            dateHistogram: Elastic.Elasticsearch.RollupDateHistogramGrouping,
            histogram: Elastic.Elasticsearch.RollupHistogramGrouping? = nil,
            terms: Elastic.Elasticsearch.RollupTermsGrouping? = nil
        ) {
            self.dateHistogram = dateHistogram
            self.histogram = histogram
            self.terms = terms
        }
    }
}
