public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformPivot: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var groupBy: [String: Elastic.Elasticsearch.TransformPivotGroupByContainer]?

        public init(aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil, groupBy: [String: Elastic.Elasticsearch.TransformPivotGroupByContainer]? = nil) {
            self.aggregations = aggregations
            self.groupBy = groupBy
        }
    }
}
