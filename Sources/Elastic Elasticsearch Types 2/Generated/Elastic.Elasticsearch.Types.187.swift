public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetJobsRollupJobStatus: Hashable, Sendable, JSON.Coded {
        public var jobState: Elastic.Elasticsearch.RollupGetJobsRollupJobStatus.JobState
        public var currentPosition: [String: JSON]?
        public var upgradedDocId: Bool?

        public init(jobState: Elastic.Elasticsearch.RollupGetJobsRollupJobStatus.JobState, currentPosition: [String: JSON]? = nil, upgradedDocId: Bool? = nil) {
            self.jobState = jobState
            self.currentPosition = currentPosition
            self.upgradedDocId = upgradedDocId
        }
    }
}

extension Elastic.Elasticsearch.RollupGetJobsRollupJobStatus.JobState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "indexing": .indexing
            case "stopping": .stopping
            case "stopped": .stopped
            case "aborting": .aborting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .indexing: "indexing"
        case .stopping: "stopping"
        case .stopped: "stopped"
        case .aborting: "aborting"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.RollupGetJobsRollupJobStatus {
    public enum JobState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case indexing
        case stopping
        case stopped
        case aborting
        case other(String)
    }
}
