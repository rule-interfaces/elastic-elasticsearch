public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceScoreDecisionProbability: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var label: String
        public var probability: Double

        public init(value: Int64, label: String, probability: Double) {
            self.value = value
            self.label = label
            self.probability = probability
        }
    }
}
