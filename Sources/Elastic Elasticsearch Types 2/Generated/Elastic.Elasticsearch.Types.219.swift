public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsDateRangeExpression: Hashable, Sendable, JSON.Coded {
        public var from: Elastic.Elasticsearch.AggregationsFieldDateMath?
        public var key: String?
        public var to: Elastic.Elasticsearch.AggregationsFieldDateMath?

        public init(from: Elastic.Elasticsearch.AggregationsFieldDateMath? = nil, key: String? = nil, to: Elastic.Elasticsearch.AggregationsFieldDateMath? = nil) {
            self.from = from
            self.key = key
            self.to = to
        }
    }
}
