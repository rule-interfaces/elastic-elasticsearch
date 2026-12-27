public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDecisionResult: Hashable, Sendable, JSON.Coded {
        public var answers: [String: Elastic.Elasticsearch.InferenceDecisionAnswer]

        public init(answers: [String: Elastic.Elasticsearch.InferenceDecisionAnswer]) {
            self.answers = answers
        }
    }
}
