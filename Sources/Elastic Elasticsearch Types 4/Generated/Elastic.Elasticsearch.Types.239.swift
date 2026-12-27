public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageWatcherWatch: Hashable, Sendable, JSON.Coded {
        public var input: [String: Elastic.Elasticsearch.XpackUsageCounter]
        public var trigger: Elastic.Elasticsearch.XpackUsageWatcherWatchTrigger
        public var condition: [String: Elastic.Elasticsearch.XpackUsageCounter]?
        public var action: [String: Elastic.Elasticsearch.XpackUsageCounter]?

        public init(
            input: [String: Elastic.Elasticsearch.XpackUsageCounter],
            trigger: Elastic.Elasticsearch.XpackUsageWatcherWatchTrigger,
            condition: [String: Elastic.Elasticsearch.XpackUsageCounter]? = nil,
            action: [String: Elastic.Elasticsearch.XpackUsageCounter]? = nil
        ) {
            self.input = input
            self.trigger = trigger
            self.condition = condition
            self.action = action
        }
    }
}
