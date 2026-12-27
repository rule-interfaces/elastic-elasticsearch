public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportDlmFrozenTransitionOverdueIndex: Hashable, Sendable, JSON.Coded {
        public var indexName: String
        public var transitionState: Elastic.Elasticsearch.HealthReportDlmFrozenTransitionOverdueIndex.TransitionState

        public init(indexName: String, transitionState: Elastic.Elasticsearch.HealthReportDlmFrozenTransitionOverdueIndex.TransitionState) {
            self.indexName = indexName
            self.transitionState = transitionState
        }
    }
}

extension Elastic.Elasticsearch.HealthReportDlmFrozenTransitionOverdueIndex.TransitionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unmarked": .unmarked
            case "marked": .marked
            case "queued": .queued
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unmarked: "unmarked"
        case .marked: "marked"
        case .queued: "queued"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.HealthReportDlmFrozenTransitionOverdueIndex {
    public enum TransitionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unmarked
        case marked
        case queued
        case running
        case other(String)
    }
}
