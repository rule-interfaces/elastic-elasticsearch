import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageWatcherWatchTrigger: Hashable, Sendable, JSON.Coded {
        @Named("_all")
        public var all: Elastic.Elasticsearch.XpackUsageCounter
        public var schedule: Elastic.Elasticsearch.XpackUsageWatcherWatchTriggerSchedule?

        public init(all: Elastic.Elasticsearch.XpackUsageCounter, schedule: Elastic.Elasticsearch.XpackUsageWatcherWatchTriggerSchedule? = nil) {
            self.all = all
            self.schedule = schedule
        }
    }
}
