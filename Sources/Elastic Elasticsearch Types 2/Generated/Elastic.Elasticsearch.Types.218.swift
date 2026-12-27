public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsExtendedBoundsFieldDateMath: Hashable, Sendable, JSON.Coded {
        public var max: Elastic.Elasticsearch.AggregationsFieldDateMath?
        public var min: Elastic.Elasticsearch.AggregationsFieldDateMath?

        public init(max: Elastic.Elasticsearch.AggregationsFieldDateMath? = nil, min: Elastic.Elasticsearch.AggregationsFieldDateMath? = nil) {
            self.max = max
            self.min = min
        }
    }
}
