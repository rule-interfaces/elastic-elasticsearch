public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResultForeachAction: Hashable, Sendable, JSON.Coded {
        public var email: Elastic.Elasticsearch.WatcherEmailResult?
        public var index: Elastic.Elasticsearch.WatcherIndexResult?
        public var logging: Elastic.Elasticsearch.WatcherLoggingResult?
        public var pagerduty: Elastic.Elasticsearch.WatcherPagerDutyResult?
        public var slack: Elastic.Elasticsearch.WatcherSlackResult?
        public var webhook: Elastic.Elasticsearch.WatcherWebhookResult?
        public var error: Elastic.Elasticsearch.ErrorCause?
        public var reason: String?

        @inline(never)
        public init(
            email: Elastic.Elasticsearch.WatcherEmailResult? = nil,
            index: Elastic.Elasticsearch.WatcherIndexResult? = nil,
            logging: Elastic.Elasticsearch.WatcherLoggingResult? = nil,
            pagerduty: Elastic.Elasticsearch.WatcherPagerDutyResult? = nil,
            slack: Elastic.Elasticsearch.WatcherSlackResult? = nil,
            webhook: Elastic.Elasticsearch.WatcherWebhookResult? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            reason: String? = nil
        ) {
            self.email = email
            self.index = index
            self.logging = logging
            self.pagerduty = pagerduty
            self.slack = slack
            self.webhook = webhook
            self.error = error
            self.reason = reason
        }
    }
}
