public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferencePredicateDecisionAnswer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferencePredicateDecisionAnswer.TypeValue
        public var probability: Double

        public init(probability: Double) {
            self.probability = probability
            self.type = .predicate
        }

        private init(type: Elastic.Elasticsearch.InferencePredicateDecisionAnswer.TypeValue, probability: Double) {
            self.type = type
            self.probability = probability
        }
    }
}

extension Elastic.Elasticsearch.InferencePredicateDecisionAnswer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferencePredicateDecisionAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predicate
    }
}
