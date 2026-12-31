public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherTriggerEventContainer: Hashable, Sendable, JSON.Coded {
        public var schedule: Elastic.Elasticsearch.WatcherScheduleTriggerEvent?

        public init(schedule: Elastic.Elasticsearch.WatcherScheduleTriggerEvent? = nil) {
            self.schedule = schedule
        }
    }
}
