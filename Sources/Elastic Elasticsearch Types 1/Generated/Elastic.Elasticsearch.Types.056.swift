public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnrichExecutePolicyExecuteEnrichPolicyStatus: Hashable, Sendable, JSON.Coded {
        public var phase: Elastic.Elasticsearch.EnrichExecutePolicyExecuteEnrichPolicyStatus.Phase
        public var step: String?

        public init(phase: Elastic.Elasticsearch.EnrichExecutePolicyExecuteEnrichPolicyStatus.Phase, step: String? = nil) {
            self.phase = phase
            self.step = step
        }
    }
}

extension Elastic.Elasticsearch.EnrichExecutePolicyExecuteEnrichPolicyStatus.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED": .scheduled
            case "RUNNING": .running
            case "COMPLETE": .complete
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "SCHEDULED"
        case .running: "RUNNING"
        case .complete: "COMPLETE"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.EnrichExecutePolicyExecuteEnrichPolicyStatus {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case running
        case complete
        case failed
        case cancelled
        case other(String)
    }
}
