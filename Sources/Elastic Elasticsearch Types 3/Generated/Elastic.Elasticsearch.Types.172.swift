public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTopMetricsAggregate: Hashable, Sendable, JSON.Coded {
        public var top: [Elastic.Elasticsearch.AggregationsTopMetrics]
        public var meta: [String: JSON]?

        public init(top: [Elastic.Elasticsearch.AggregationsTopMetrics], meta: [String: JSON]? = nil) {
            self.top = top
            self.meta = meta
        }
    }
}
