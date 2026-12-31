public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherAction: Hashable, Sendable, JSON.Coded {
        public var actionType: Elastic.Elasticsearch.WatcherAction.ActionType?
        public var condition: Elastic.Elasticsearch.WatcherConditionContainer?
        public var foreach: String?
        public var maxIterations: Int64?
        public var name: String?
        public var throttlePeriod: Elastic.Elasticsearch.Duration?
        public var throttlePeriodInMillis: Int64?
        public var transform: Elastic.Elasticsearch.TransformContainer?
        public var index: Elastic.Elasticsearch.WatcherIndexAction?
        public var logging: Elastic.Elasticsearch.WatcherLoggingAction?
        public var email: Elastic.Elasticsearch.WatcherEmailAction?
        public var pagerduty: Elastic.Elasticsearch.WatcherPagerDutyAction?
        public var slack: Elastic.Elasticsearch.WatcherSlackAction?
        public var webhook: Elastic.Elasticsearch.WatcherWebhookAction?

        @inline(never)
        public init(
            actionType: Elastic.Elasticsearch.WatcherAction.ActionType? = nil,
            condition: Elastic.Elasticsearch.WatcherConditionContainer? = nil,
            foreach: String? = nil,
            maxIterations: Int64? = nil,
            name: String? = nil,
            throttlePeriod: Elastic.Elasticsearch.Duration? = nil,
            throttlePeriodInMillis: Int64? = nil,
            transform: Elastic.Elasticsearch.TransformContainer? = nil,
            index: Elastic.Elasticsearch.WatcherIndexAction? = nil,
            logging: Elastic.Elasticsearch.WatcherLoggingAction? = nil,
            email: Elastic.Elasticsearch.WatcherEmailAction? = nil,
            pagerduty: Elastic.Elasticsearch.WatcherPagerDutyAction? = nil,
            slack: Elastic.Elasticsearch.WatcherSlackAction? = nil,
            webhook: Elastic.Elasticsearch.WatcherWebhookAction? = nil
        ) {
            self.actionType = actionType
            self.condition = condition
            self.foreach = foreach
            self.maxIterations = maxIterations
            self.name = name
            self.throttlePeriod = throttlePeriod
            self.throttlePeriodInMillis = throttlePeriodInMillis
            self.transform = transform
            self.index = index
            self.logging = logging
            self.email = email
            self.pagerduty = pagerduty
            self.slack = slack
            self.webhook = webhook
        }
    }
}

extension Elastic.Elasticsearch.WatcherAction.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "webhook": .webhook
            case "index": .index
            case "logging": .logging
            case "slack": .slack
            case "pagerduty": .pagerduty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .webhook: "webhook"
        case .index: "index"
        case .logging: "logging"
        case .slack: "slack"
        case .pagerduty: "pagerduty"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherAction {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case webhook
        case index
        case logging
        case slack
        case pagerduty
        case other(String)
    }
}
