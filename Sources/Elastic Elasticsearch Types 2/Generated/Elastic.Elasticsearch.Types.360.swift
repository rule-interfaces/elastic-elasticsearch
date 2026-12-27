public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelAssignmentRoutingStateAndReason: Hashable, Sendable, JSON.Coded {
        public var routingState: Elastic.Elasticsearch.MlTrainedModelAssignmentRoutingStateAndReason.RoutingState
        public var reason: String?

        public init(routingState: Elastic.Elasticsearch.MlTrainedModelAssignmentRoutingStateAndReason.RoutingState, reason: String? = nil) {
            self.routingState = routingState
            self.reason = reason
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelAssignmentRoutingStateAndReason.RoutingState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "started": .started
            case "starting": .starting
            case "stopped": .stopped
            case "stopping": .stopping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .started: "started"
        case .starting: "starting"
        case .stopped: "stopped"
        case .stopping: "stopping"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelAssignmentRoutingStateAndReason {
    public enum RoutingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case started
        case starting
        case stopped
        case stopping
        case other(String)
    }
}
