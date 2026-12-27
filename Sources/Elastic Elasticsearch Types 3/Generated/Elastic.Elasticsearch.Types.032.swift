public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCompletionInferenceResult: Hashable, Sendable, JSON.Coded {
        public var completion: [Elastic.Elasticsearch.InferenceCompletionResult]

        public init(completion: [Elastic.Elasticsearch.InferenceCompletionResult]) {
            self.completion = completion
        }
    }
}
