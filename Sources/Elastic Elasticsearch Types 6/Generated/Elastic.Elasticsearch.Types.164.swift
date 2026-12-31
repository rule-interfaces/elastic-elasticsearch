public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResultAction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Elastic.Elasticsearch.WatcherExecutionResultAction.TypeValue
        public var status: Elastic.Elasticsearch.WatcherExecutionResultAction.Status
        public var email: Elastic.Elasticsearch.WatcherEmailResult?
        public var index: Elastic.Elasticsearch.WatcherIndexResult?
        public var logging: Elastic.Elasticsearch.WatcherLoggingResult?
        public var pagerduty: Elastic.Elasticsearch.WatcherPagerDutyResult?
        public var slack: Elastic.Elasticsearch.WatcherSlackResult?
        public var webhook: Elastic.Elasticsearch.WatcherWebhookResult?
        public var error: Elastic.Elasticsearch.ErrorCause?
        public var reason: String?
        public var condition: Elastic.Elasticsearch.WatcherExecutionResultCondition?
        public var transform: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherExecutionResultTransform>?
        public var foreach: [Elastic.Elasticsearch.WatcherExecutionResultForeachAction]?
        public var maxIterations: Int64?
        public var numberOfActionsExecuted: Int64?

        @inline(never)
        public init(
            id: String,
            type: Elastic.Elasticsearch.WatcherExecutionResultAction.TypeValue,
            status: Elastic.Elasticsearch.WatcherExecutionResultAction.Status,
            email: Elastic.Elasticsearch.WatcherEmailResult? = nil,
            index: Elastic.Elasticsearch.WatcherIndexResult? = nil,
            logging: Elastic.Elasticsearch.WatcherLoggingResult? = nil,
            pagerduty: Elastic.Elasticsearch.WatcherPagerDutyResult? = nil,
            slack: Elastic.Elasticsearch.WatcherSlackResult? = nil,
            webhook: Elastic.Elasticsearch.WatcherWebhookResult? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            reason: String? = nil,
            condition: Elastic.Elasticsearch.WatcherExecutionResultCondition? = nil,
            transform: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherExecutionResultTransform>? = nil,
            foreach: [Elastic.Elasticsearch.WatcherExecutionResultForeachAction]? = nil,
            maxIterations: Int64? = nil,
            numberOfActionsExecuted: Int64? = nil
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.email = email
            self.index = index
            self.logging = logging
            self.pagerduty = pagerduty
            self.slack = slack
            self.webhook = webhook
            self.error = error
            self.reason = reason
            self.condition = condition
            self.transform = transform
            self.foreach = foreach
            self.maxIterations = maxIterations
            self.numberOfActionsExecuted = numberOfActionsExecuted
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultAction.TypeValue {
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

extension Elastic.Elasticsearch.WatcherExecutionResultAction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            case "partial_failure": .partialFailure
            case "acknowledged": .acknowledged
            case "throttled": .throttled
            case "condition_failed": .conditionFailed
            case "simulated": .simulated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .partialFailure: "partial_failure"
        case .acknowledged: "acknowledged"
        case .throttled: "throttled"
        case .conditionFailed: "condition_failed"
        case .simulated: "simulated"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case webhook
        case index
        case logging
        case slack
        case pagerduty
        case other(String)
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultAction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case partialFailure
        case acknowledged
        case throttled
        case conditionFailed
        case simulated
        case other(String)
    }
}
