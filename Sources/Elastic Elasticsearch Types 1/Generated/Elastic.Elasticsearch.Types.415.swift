public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChoiceDecisionProbability: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var probability: Double

        public init(value: String, probability: Double) {
            self.value = value
            self.probability = probability
        }
    }
}
