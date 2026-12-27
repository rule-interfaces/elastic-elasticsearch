public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChoiceDecisionAnswer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferenceChoiceDecisionAnswer.TypeValue
        public var choice: String
        public var probabilities: [Elastic.Elasticsearch.InferenceChoiceDecisionProbability]
        public var confidence: Double

        public init(choice: String, probabilities: [Elastic.Elasticsearch.InferenceChoiceDecisionProbability], confidence: Double) {
            self.choice = choice
            self.probabilities = probabilities
            self.confidence = confidence
            self.type = .choice
        }

        private init(
            type: Elastic.Elasticsearch.InferenceChoiceDecisionAnswer.TypeValue,
            choice: String,
            probabilities: [Elastic.Elasticsearch.InferenceChoiceDecisionProbability],
            confidence: Double
        ) {
            self.type = type
            self.choice = choice
            self.probabilities = probabilities
            self.confidence = confidence
        }
    }
}

extension Elastic.Elasticsearch.InferenceChoiceDecisionAnswer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceChoiceDecisionAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case choice
    }
}
