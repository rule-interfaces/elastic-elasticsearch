public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsMissingAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?

        public init(field: String? = nil, missing: Elastic.Elasticsearch.AggregationsMissing? = nil) {
            self.field = field
            self.missing = missing
        }
    }
}
