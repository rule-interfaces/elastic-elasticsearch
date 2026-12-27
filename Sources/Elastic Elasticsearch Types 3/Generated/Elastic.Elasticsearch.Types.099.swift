public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlModelSnapshotUpgrade: Hashable, Sendable, JSON.Coded {
        public var jobId: String
        public var snapshotId: String
        public var state: Elastic.Elasticsearch.MlModelSnapshotUpgrade.State
        public var node: [String: Elastic.Elasticsearch.MlDiscoveryNodeContent]
        public var assignmentExplanation: String

        public init(
            jobId: String,
            snapshotId: String,
            state: Elastic.Elasticsearch.MlModelSnapshotUpgrade.State,
            node: [String: Elastic.Elasticsearch.MlDiscoveryNodeContent],
            assignmentExplanation: String
        ) {
            self.jobId = jobId
            self.snapshotId = snapshotId
            self.state = state
            self.node = node
            self.assignmentExplanation = assignmentExplanation
        }
    }
}

extension Elastic.Elasticsearch.MlModelSnapshotUpgrade.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "loading_old_state": .loadingOldState
            case "saving_new_state": .savingNewState
            case "stopped": .stopped
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .loadingOldState: "loading_old_state"
        case .savingNewState: "saving_new_state"
        case .stopped: "stopped"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlModelSnapshotUpgrade {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case loadingOldState
        case savingNewState
        case stopped
        case failed
        case other(String)
    }
}
