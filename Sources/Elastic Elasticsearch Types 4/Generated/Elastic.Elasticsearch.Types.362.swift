public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherPagerDutyResult: Hashable, Sendable, JSON.Coded {
        public var event: Elastic.Elasticsearch.WatcherPagerDutyEvent
        public var reason: String?
        public var request: Elastic.Elasticsearch.WatcherHttpInputRequestResult?
        public var response: Elastic.Elasticsearch.WatcherHttpInputResponseResult?

        public init(
            event: Elastic.Elasticsearch.WatcherPagerDutyEvent,
            reason: String? = nil,
            request: Elastic.Elasticsearch.WatcherHttpInputRequestResult? = nil,
            response: Elastic.Elasticsearch.WatcherHttpInputResponseResult? = nil
        ) {
            self.event = event
            self.reason = reason
            self.request = request
            self.response = response
        }
    }
}
