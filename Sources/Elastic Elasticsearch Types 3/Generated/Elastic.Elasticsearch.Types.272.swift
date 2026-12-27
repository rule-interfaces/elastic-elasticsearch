public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchFetchProfile: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var description: String
        public var timeInNanos: Int64
        public var breakdown: Elastic.Elasticsearch.SearchFetchProfileBreakdown
        public var debug: Elastic.Elasticsearch.SearchFetchProfileDebug?
        public var children: [Elastic.Elasticsearch.SearchFetchProfile]?

        public init(
            type: String,
            description: String,
            timeInNanos: Int64,
            breakdown: Elastic.Elasticsearch.SearchFetchProfileBreakdown,
            debug: Elastic.Elasticsearch.SearchFetchProfileDebug? = nil,
            children: [Elastic.Elasticsearch.SearchFetchProfile]? = nil
        ) {
            self.type = type
            self.description = description
            self.timeInNanos = timeInNanos
            self.breakdown = breakdown
            self.debug = debug
            self.children = children
        }
    }
}
