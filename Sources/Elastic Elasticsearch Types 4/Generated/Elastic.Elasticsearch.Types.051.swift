public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDecisionDecisionTaskSettings: Hashable, Sendable, JSON.Coded {
        public var questions: [String: Elastic.Elasticsearch.InferenceDecisionDecisionQuestion]?

        public init(questions: [String: Elastic.Elasticsearch.InferenceDecisionDecisionQuestion]? = nil) {
            self.questions = questions
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDecisionInferenceResult: Hashable, Sendable, JSON.Coded {
        public var decision: Elastic.Elasticsearch.InferenceDecisionResult

        public init(decision: Elastic.Elasticsearch.InferenceDecisionResult) {
            self.decision = decision
        }
    }
}
