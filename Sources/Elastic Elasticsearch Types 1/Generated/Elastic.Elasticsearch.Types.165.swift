public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCompletionResult: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}
