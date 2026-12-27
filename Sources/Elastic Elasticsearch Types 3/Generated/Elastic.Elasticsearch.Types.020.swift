public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDownsamplingRound: Hashable, Sendable, JSON.Coded {
        public var after: Elastic.Elasticsearch.Duration
        public var fixedInterval: String

        public init(after: Elastic.Elasticsearch.Duration, fixedInterval: String) {
            self.after = after
            self.fixedInterval = fixedInterval
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamFailureStore: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var lifecycle: Elastic.Elasticsearch.IndicesFailureStoreLifecycle?

        public init(enabled: Bool? = nil, lifecycle: Elastic.Elasticsearch.IndicesFailureStoreLifecycle? = nil) {
            self.enabled = enabled
            self.lifecycle = lifecycle
        }
    }
}
