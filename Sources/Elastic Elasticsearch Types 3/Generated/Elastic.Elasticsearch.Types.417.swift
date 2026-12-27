public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchKnnCollectorResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var reason: String
        public var timeInNanos: Int64
        public var time: Elastic.Elasticsearch.Duration?
        public var children: [Elastic.Elasticsearch.SearchKnnCollectorResult]?

        public init(name: String, reason: String, timeInNanos: Int64, time: Elastic.Elasticsearch.Duration? = nil, children: [Elastic.Elasticsearch.SearchKnnCollectorResult]? = nil) {
            self.name = name
            self.reason = reason
            self.timeInNanos = timeInNanos
            self.time = time
            self.children = children
        }
    }
}
