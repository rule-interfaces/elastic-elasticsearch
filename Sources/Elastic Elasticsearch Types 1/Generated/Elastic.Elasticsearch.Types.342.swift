public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDecisionPredicateDecisionQuestion: Hashable, Sendable, JSON.Coded {
        public var instructions: String
        public let type: Elastic.Elasticsearch.InferenceDecisionPredicateDecisionQuestion.TypeValue

        public init(instructions: String) {
            self.instructions = instructions
            self.type = .predicate
        }

        private init(instructions: String, type: Elastic.Elasticsearch.InferenceDecisionPredicateDecisionQuestion.TypeValue) {
            self.instructions = instructions
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.InferenceDecisionPredicateDecisionQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceDecisionPredicateDecisionQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case predicate
    }
}
