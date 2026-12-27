public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchQueryProfile: Hashable, Sendable, JSON.Coded {
        public var breakdown: Elastic.Elasticsearch.SearchQueryBreakdown
        public var description: String
        public var timeInNanos: Int64
        public var type: String
        public var debug: [String: JSON]?
        public var children: [Elastic.Elasticsearch.SearchQueryProfile]?

        public init(
            breakdown: Elastic.Elasticsearch.SearchQueryBreakdown,
            description: String,
            timeInNanos: Int64,
            type: String,
            debug: [String: JSON]? = nil,
            children: [Elastic.Elasticsearch.SearchQueryProfile]? = nil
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
