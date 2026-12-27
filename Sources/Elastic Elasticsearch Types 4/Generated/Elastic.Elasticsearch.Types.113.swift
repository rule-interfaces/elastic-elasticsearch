public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherWatchStatus: Hashable, Sendable, JSON.Coded {
        public var actions: [String: Elastic.Elasticsearch.WatcherActionStatus]
        public var state: Elastic.Elasticsearch.WatcherActivationState
        public var version: Int64
        public var lastChecked: Elastic.Elasticsearch.DateTime?
        public var lastMetCondition: Elastic.Elasticsearch.DateTime?
        public var executionState: String?

        public init(
            actions: [String: Elastic.Elasticsearch.WatcherActionStatus],
            state: Elastic.Elasticsearch.WatcherActivationState,
            version: Int64,
            lastChecked: Elastic.Elasticsearch.DateTime? = nil,
            lastMetCondition: Elastic.Elasticsearch.DateTime? = nil,
            executionState: String? = nil
        ) {
            self.actions = actions
            self.state = state
            self.version = version
            self.lastChecked = lastChecked
            self.lastMetCondition = lastMetCondition
            self.executionState = executionState
        }
    }
}
