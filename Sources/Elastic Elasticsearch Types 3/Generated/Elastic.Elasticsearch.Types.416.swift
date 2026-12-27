public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchKnnQueryProfileResult: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var description: String
        public var timeInNanos: Int64
        public var breakdown: Elastic.Elasticsearch.SearchKnnQueryProfileBreakdown
        public var time: Elastic.Elasticsearch.Duration?
        public var debug: [String: JSON]?
        public var children: [Elastic.Elasticsearch.SearchKnnQueryProfileResult]?

        public init(
            type: String,
            description: String,
            timeInNanos: Int64,
            breakdown: Elastic.Elasticsearch.SearchKnnQueryProfileBreakdown,
            time: Elastic.Elasticsearch.Duration? = nil,
            debug: [String: JSON]? = nil,
            children: [Elastic.Elasticsearch.SearchKnnQueryProfileResult]? = nil
        ) {
            self.type = type
            self.description = description
            self.timeInNanos = timeInNanos
            self.breakdown = breakdown
            self.time = time
            self.debug = debug
            self.children = children
        }
    }
}
