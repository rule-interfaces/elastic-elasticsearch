public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDatafeedStats: Hashable, Sendable, JSON.Coded {
        public var datafeedId: String
        public var state: Elastic.Elasticsearch.MlDatafeedStats.State
        public var assignmentExplanation: String?
        public var node: Elastic.Elasticsearch.MlDiscoveryNodeCompact?
        public var timingStats: Elastic.Elasticsearch.MlDatafeedTimingStats?
        public var runningState: Elastic.Elasticsearch.MlDatafeedRunningState?

        public init(
            datafeedId: String,
            state: Elastic.Elasticsearch.MlDatafeedStats.State,
            assignmentExplanation: String? = nil,
            node: Elastic.Elasticsearch.MlDiscoveryNodeCompact? = nil,
            timingStats: Elastic.Elasticsearch.MlDatafeedTimingStats? = nil,
            runningState: Elastic.Elasticsearch.MlDatafeedRunningState? = nil
        ) {
            self.datafeedId = datafeedId
            self.state = state
            self.assignmentExplanation = assignmentExplanation
            self.node = node
            self.timingStats = timingStats
            self.runningState = runningState
        }
    }
}

extension Elastic.Elasticsearch.MlDatafeedStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "stopped": .stopped
            case "starting": .starting
            case "stopping": .stopping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .stopped: "stopped"
        case .starting: "starting"
        case .stopping: "stopping"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlDatafeedStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case stopped
        case starting
        case stopping
        case other(String)
    }
}
