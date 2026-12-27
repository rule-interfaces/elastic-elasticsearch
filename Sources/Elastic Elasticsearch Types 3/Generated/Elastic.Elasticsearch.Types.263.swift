public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsFrequentItemSetsField: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var exclude: Elastic.Elasticsearch.AggregationsTermsExclude?
        public var include: Elastic.Elasticsearch.AggregationsTermsInclude?

        public init(field: String, exclude: Elastic.Elasticsearch.AggregationsTermsExclude? = nil, include: Elastic.Elasticsearch.AggregationsTermsInclude? = nil) {
            self.field = field
            self.exclude = exclude
            self.include = include
        }
    }
}
