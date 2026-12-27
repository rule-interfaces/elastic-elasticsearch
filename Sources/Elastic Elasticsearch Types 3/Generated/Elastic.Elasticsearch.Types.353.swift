public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionState: Hashable, Sendable, JSON.Coded {
        public var successful: Bool
        public var timestamp: Elastic.Elasticsearch.DateTime
        public var reason: String?

        public init(successful: Bool, timestamp: Elastic.Elasticsearch.DateTime, reason: String? = nil) {
            self.successful = successful
            self.timestamp = timestamp
            self.reason = reason
        }
    }
}
