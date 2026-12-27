public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherActivationStatus: Hashable, Sendable, JSON.Coded {
        public var actions: [String: Elastic.Elasticsearch.WatcherActionStatus]
        public var state: Elastic.Elasticsearch.WatcherActivationState
        public var version: Int64

        public init(actions: [String: Elastic.Elasticsearch.WatcherActionStatus], state: Elastic.Elasticsearch.WatcherActivationState, version: Int64) {
            self.actions = actions
            self.state = state
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherTriggerContainer: Hashable, Sendable, JSON.Coded {
        public var schedule: Elastic.Elasticsearch.WatcherScheduleContainer?

        public init(schedule: Elastic.Elasticsearch.WatcherScheduleContainer? = nil) {
            self.schedule = schedule
        }
    }
}
