public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherStatsWatchRecordStats: Hashable, Sendable, JSON.Coded {
        public var executionTime: Elastic.Elasticsearch.DateTime
        public var executionPhase: Elastic.Elasticsearch.WatcherStatsWatchRecordStats.ExecutionPhase
        public var triggeredTime: Elastic.Elasticsearch.DateTime
        public var watchId: String
        public var watchRecordId: String
        public var executedActions: [String]?

        public init(
            executionTime: Elastic.Elasticsearch.DateTime,
            executionPhase: Elastic.Elasticsearch.WatcherStatsWatchRecordStats.ExecutionPhase,
            triggeredTime: Elastic.Elasticsearch.DateTime,
            watchId: String,
            watchRecordId: String,
            executedActions: [String]? = nil
        ) {
            self.executionTime = executionTime
            self.executionPhase = executionPhase
            self.triggeredTime = triggeredTime
            self.watchId = watchId
            self.watchRecordId = watchRecordId
            self.executedActions = executedActions
        }
    }
}

extension Elastic.Elasticsearch.WatcherStatsWatchRecordStats.ExecutionPhase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaits_execution": .awaitsExecution
            case "started": .started
            case "input": .input
            case "condition": .condition
            case "actions": .actions
            case "watch_transform": .watchTransform
            case "aborted": .aborted
            case "finished": .finished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitsExecution: "awaits_execution"
        case .started: "started"
        case .input: "input"
        case .condition: "condition"
        case .actions: "actions"
        case .watchTransform: "watch_transform"
        case .aborted: "aborted"
        case .finished: "finished"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherStatsWatchRecordStats {
    public enum ExecutionPhase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitsExecution
        case started
        case input
        case condition
        case actions
        case watchTransform
        case aborted
        case finished
        case other(String)
    }
}
