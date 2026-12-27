import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageWatcherWatchTriggerSchedule: Hashable, Sendable, JSON.Coded {
        public var active: Int64
        public var total: Int64
        public var cron: Elastic.Elasticsearch.XpackUsageCounter
        @Named("_all")
        public var all: Elastic.Elasticsearch.XpackUsageCounter

        public init(active: Int64, total: Int64, cron: Elastic.Elasticsearch.XpackUsageCounter, all: Elastic.Elasticsearch.XpackUsageCounter) {
            self.active = active
            self.total = total
            self.cron = cron
            self.all = all
        }
    }
}
