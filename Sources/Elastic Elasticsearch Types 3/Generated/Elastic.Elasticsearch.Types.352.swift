public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherAcknowledgeState: Hashable, Sendable, JSON.Coded {
        public var state: Elastic.Elasticsearch.WatcherAcknowledgeState.State
        public var timestamp: Elastic.Elasticsearch.DateTime

        public init(state: Elastic.Elasticsearch.WatcherAcknowledgeState.State, timestamp: Elastic.Elasticsearch.DateTime) {
            self.state = state
            self.timestamp = timestamp
        }
    }
}

extension Elastic.Elasticsearch.WatcherAcknowledgeState.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaits_successful_execution": .awaitsSuccessfulExecution
            case "ackable": .ackable
            case "acked": .acked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitsSuccessfulExecution: "awaits_successful_execution"
        case .ackable: "ackable"
        case .acked: "acked"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherAcknowledgeState {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitsSuccessfulExecution
        case ackable
        case acked
        case other(String)
    }
}
