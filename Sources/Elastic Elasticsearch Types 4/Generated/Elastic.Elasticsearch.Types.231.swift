public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherActionStatus: Hashable, Sendable, JSON.Coded {
        public var ack: Elastic.Elasticsearch.WatcherAcknowledgeState
        public var lastExecution: Elastic.Elasticsearch.WatcherExecutionState?
        public var lastSuccessfulExecution: Elastic.Elasticsearch.WatcherExecutionState?
        public var lastThrottle: Elastic.Elasticsearch.WatcherThrottleState?

        public init(
            ack: Elastic.Elasticsearch.WatcherAcknowledgeState,
            lastExecution: Elastic.Elasticsearch.WatcherExecutionState? = nil,
            lastSuccessfulExecution: Elastic.Elasticsearch.WatcherExecutionState? = nil,
            lastThrottle: Elastic.Elasticsearch.WatcherThrottleState? = nil
        ) {
            self.ack = ack
            self.lastExecution = lastExecution
            self.lastSuccessfulExecution = lastSuccessfulExecution
            self.lastThrottle = lastThrottle
        }
    }
}
