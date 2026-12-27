public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherScheduleTriggerEvent: Hashable, Sendable, JSON.Coded {
        public var scheduledTime: Elastic.Elasticsearch.DateTime
        public var triggeredTime: Elastic.Elasticsearch.DateTime?

        public init(scheduledTime: Elastic.Elasticsearch.DateTime, triggeredTime: Elastic.Elasticsearch.DateTime? = nil) {
            self.scheduledTime = scheduledTime
            self.triggeredTime = triggeredTime
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageAnalytics: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var stats: Elastic.Elasticsearch.XpackUsageAnalyticsStatistics

        public init(available: Bool, enabled: Bool, stats: Elastic.Elasticsearch.XpackUsageAnalyticsStatistics) {
            self.available = available
            self.enabled = enabled
            self.stats = stats
        }
    }
}
