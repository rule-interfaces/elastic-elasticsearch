public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherTriggerEventResult: Hashable, Sendable, JSON.Coded {
        public var manual: Elastic.Elasticsearch.WatcherTriggerEventContainer
        public var triggeredTime: Elastic.Elasticsearch.DateTime
        public var type: String

        public init(manual: Elastic.Elasticsearch.WatcherTriggerEventContainer, triggeredTime: Elastic.Elasticsearch.DateTime, type: String) {
            self.manual = manual
            self.triggeredTime = triggeredTime
            self.type = type
        }
    }
}
