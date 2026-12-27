public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformRetentionPolicy: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var maxAge: Elastic.Elasticsearch.Duration

        public init(field: String, maxAge: Elastic.Elasticsearch.Duration) {
            self.field = field
            self.maxAge = maxAge
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherActivationState: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var timestamp: Elastic.Elasticsearch.DateTime

        public init(active: Bool, timestamp: Elastic.Elasticsearch.DateTime) {
            self.active = active
            self.timestamp = timestamp
        }
    }
}
