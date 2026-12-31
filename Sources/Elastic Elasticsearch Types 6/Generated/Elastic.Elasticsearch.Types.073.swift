import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecuteWatchWatchRecord: Hashable, Sendable, JSON.Coded {
        @Named("@timestamp")
        public var timestamp: Elastic.Elasticsearch.DateTime
        public var node: String
        public var state: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord.State
        public var triggerEvent: Elastic.Elasticsearch.WatcherTriggerEventResult
        public var watchId: String
        public var condition: Elastic.Elasticsearch.WatcherConditionContainer?
        public var input: Elastic.Elasticsearch.WatcherInputContainer?
        public var metadata: [String: JSON]?
        public var result: Elastic.Elasticsearch.WatcherExecutionResult?
        public var user: String?
        public var status: Elastic.Elasticsearch.WatcherWatchStatus?
        public var messages: [String]?
        public var vars: [String: JSON]?
        public var exception: Elastic.Elasticsearch.ErrorCause?

        @inline(never)
        public init(
            timestamp: Elastic.Elasticsearch.DateTime,
            node: String,
            state: Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord.State,
            triggerEvent: Elastic.Elasticsearch.WatcherTriggerEventResult,
            watchId: String,
            condition: Elastic.Elasticsearch.WatcherConditionContainer? = nil,
            input: Elastic.Elasticsearch.WatcherInputContainer? = nil,
            metadata: [String: JSON]? = nil,
            result: Elastic.Elasticsearch.WatcherExecutionResult? = nil,
            user: String? = nil,
            status: Elastic.Elasticsearch.WatcherWatchStatus? = nil,
            messages: [String]? = nil,
            vars: [String: JSON]? = nil,
            exception: Elastic.Elasticsearch.ErrorCause? = nil
        ) {
            self.timestamp = timestamp
            self.node = node
            self.state = state
            self.triggerEvent = triggerEvent
            self.watchId = watchId
            self.condition = condition
            self.input = input
            self.metadata = metadata
            self.result = result
            self.user = user
            self.status = status
            self.messages = messages
            self.vars = vars
            self.exception = exception
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaits_execution": .awaitsExecution
            case "checking": .checking
            case "execution_not_needed": .executionNotNeeded
            case "throttled": .throttled
            case "executed": .executed
            case "failed": .failed
            case "deleted_while_queued": .deletedWhileQueued
            case "not_executed_already_queued": .notExecutedAlreadyQueued
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitsExecution: "awaits_execution"
        case .checking: "checking"
        case .executionNotNeeded: "execution_not_needed"
        case .throttled: "throttled"
        case .executed: "executed"
        case .failed: "failed"
        case .deletedWhileQueued: "deleted_while_queued"
        case .notExecutedAlreadyQueued: "not_executed_already_queued"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecuteWatchWatchRecord {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitsExecution
        case checking
        case executionNotNeeded
        case throttled
        case executed
        case failed
        case deletedWhileQueued
        case notExecutedAlreadyQueued
        case other(String)
    }
}
