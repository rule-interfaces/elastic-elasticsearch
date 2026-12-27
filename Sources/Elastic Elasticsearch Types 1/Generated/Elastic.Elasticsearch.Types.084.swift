public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAnthropicTaskSettings: Hashable, Sendable, JSON.Coded {
        public var maxTokens: Int64
        public var temperature: Double?
        public var topK: Int64?
        public var topP: Double?

        public init(maxTokens: Int64, temperature: Double? = nil, topK: Int64? = nil, topP: Double? = nil) {
            self.maxTokens = maxTokens
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
        }
    }
}
