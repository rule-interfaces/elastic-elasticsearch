public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchAggregationProfile: Hashable, Sendable, JSON.Coded {
        public var breakdown: Elastic.Elasticsearch.SearchAggregationBreakdown
        public var description: String
        public var timeInNanos: Int64
        public var type: String
        public var debug: Elastic.Elasticsearch.SearchAggregationProfileDebug?
        public var children: [Elastic.Elasticsearch.SearchAggregationProfile]?

        public init(
            breakdown: Elastic.Elasticsearch.SearchAggregationBreakdown,
            description: String,
            timeInNanos: Int64,
            type: String,
            debug: Elastic.Elasticsearch.SearchAggregationProfileDebug? = nil,
            children: [Elastic.Elasticsearch.SearchAggregationProfile]? = nil
        ) {
            self.breakdown = breakdown
            self.description = description
            self.timeInNanos = timeInNanos
            self.type = type
            self.debug = debug
            self.children = children
        }
    }
}
