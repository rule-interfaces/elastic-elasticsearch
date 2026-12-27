public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherThrottleState: Hashable, Sendable, JSON.Coded {
        public var reason: String
        public var timestamp: Elastic.Elasticsearch.DateTime

        public init(reason: String, timestamp: Elastic.Elasticsearch.DateTime) {
            self.reason = reason
            self.timestamp = timestamp
        }
    }
}
