public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageWatcher: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var execution: Elastic.Elasticsearch.XpackUsageWatcherActions
        public var watch: Elastic.Elasticsearch.XpackUsageWatcherWatch
        public var count: Elastic.Elasticsearch.XpackUsageCounter

        public init(
            available: Bool,
            enabled: Bool,
            execution: Elastic.Elasticsearch.XpackUsageWatcherActions,
            watch: Elastic.Elasticsearch.XpackUsageWatcherWatch,
            count: Elastic.Elasticsearch.XpackUsageCounter
        ) {
            self.available = available
            self.enabled = enabled
            self.execution = execution
            self.watch = watch
            self.count = count
        }
    }
}
