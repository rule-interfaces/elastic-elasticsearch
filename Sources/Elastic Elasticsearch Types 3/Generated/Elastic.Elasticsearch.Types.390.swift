public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceScoreDecisionAnswer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferenceScoreDecisionAnswer.TypeValue
        public var score: Double
        public var probabilities: [Elastic.Elasticsearch.InferenceScoreDecisionProbability]
        public var confidence: Double

        public init(score: Double, probabilities: [Elastic.Elasticsearch.InferenceScoreDecisionProbability], confidence: Double) {
            self.score = score
            self.probabilities = probabilities
            self.confidence = confidence
            self.type = .score
        }

        private init(type: Elastic.Elasticsearch.InferenceScoreDecisionAnswer.TypeValue, score: Double, probabilities: [Elastic.Elasticsearch.InferenceScoreDecisionProbability], confidence: Double) {
            self.type = type
            self.score = score
            self.probabilities = probabilities
            self.confidence = confidence
        }
    }
}

extension Elastic.Elasticsearch.InferenceScoreDecisionAnswer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceScoreDecisionAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}
