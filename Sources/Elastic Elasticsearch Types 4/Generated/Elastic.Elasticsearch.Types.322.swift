public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDecisionScoreDecisionQuestion: Hashable, Sendable, JSON.Coded {
        public var instructions: String
        public let type: Elastic.Elasticsearch.InferenceDecisionScoreDecisionQuestion.TypeValue
        public var levels: [Elastic.Elasticsearch.InferenceDecisionDecisionScoreLevel]

        public init(instructions: String, levels: [Elastic.Elasticsearch.InferenceDecisionDecisionScoreLevel]) {
            self.instructions = instructions
            self.levels = levels
            self.type = .score
        }

        private init(instructions: String, type: Elastic.Elasticsearch.InferenceDecisionScoreDecisionQuestion.TypeValue, levels: [Elastic.Elasticsearch.InferenceDecisionDecisionScoreLevel]) {
            self.instructions = instructions
            self.type = type
            self.levels = levels
        }
    }
}

extension Elastic.Elasticsearch.InferenceDecisionScoreDecisionQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceDecisionScoreDecisionQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}
