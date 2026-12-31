public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherWatch: Hashable, Sendable, JSON.Coded {
        public var actions: [String: Elastic.Elasticsearch.WatcherAction]
        public var input: Elastic.Elasticsearch.WatcherInputContainer
        public var trigger: Elastic.Elasticsearch.WatcherTriggerContainer
        public var condition: Elastic.Elasticsearch.WatcherConditionContainer?
        public var metadata: [String: JSON]?
        public var status: Elastic.Elasticsearch.WatcherWatchStatus?
        public var throttlePeriod: Elastic.Elasticsearch.Duration?
        public var throttlePeriodInMillis: Int64?
        public var transform: Elastic.Elasticsearch.TransformContainer?

        @inline(never)
        public init(
            actions: [String: Elastic.Elasticsearch.WatcherAction],
            input: Elastic.Elasticsearch.WatcherInputContainer,
            trigger: Elastic.Elasticsearch.WatcherTriggerContainer,
            condition: Elastic.Elasticsearch.WatcherConditionContainer? = nil,
            metadata: [String: JSON]? = nil,
            status: Elastic.Elasticsearch.WatcherWatchStatus? = nil,
            throttlePeriod: Elastic.Elasticsearch.Duration? = nil,
            throttlePeriodInMillis: Int64? = nil,
            transform: Elastic.Elasticsearch.TransformContainer? = nil
        ) {
            self.actions = actions
            self.input = input
            self.trigger = trigger
            self.condition = condition
            self.metadata = metadata
            self.status = status
            self.throttlePeriod = throttlePeriod
            self.throttlePeriodInMillis = throttlePeriodInMillis
            self.transform = transform
        }
    }
}
