public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRerouteRerouteDecision: Hashable, Sendable, JSON.Coded {
        public var decider: String
        public var decision: String
        public var explanation: String

        public init(decider: String, decision: String, explanation: String) {
            self.decider = decider
            self.decision = decision
            self.explanation = explanation
        }
    }
}
