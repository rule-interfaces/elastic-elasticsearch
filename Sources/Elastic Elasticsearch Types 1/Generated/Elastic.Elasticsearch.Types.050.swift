public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAllocationExplainAllocationDecision: Hashable, Sendable, JSON.Coded {
        public var decider: String
        public var decision: Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision.Decision
        public var explanation: String

        public init(decider: String, decision: Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision.Decision, explanation: String) {
            self.decider = decider
            self.decision = decision
            self.explanation = explanation
        }
    }
}

extension Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO": .no
            case "YES": .yes
            case "THROTTLE": .throttle
            case "ALWAYS": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "NO"
        case .yes: "YES"
        case .throttle: "THROTTLE"
        case .always: "ALWAYS"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ClusterAllocationExplainAllocationDecision {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case yes
        case throttle
        case always
        case other(String)
    }
}
