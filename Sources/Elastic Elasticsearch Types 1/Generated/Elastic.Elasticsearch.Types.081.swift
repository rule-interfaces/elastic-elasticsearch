public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAmazonBedrockTaskSettings: Hashable, Sendable, JSON.Coded {
        public var maxNewTokens: Int64?
        public var temperature: Double?
        public var topK: Double?
        public var topP: Double?

        public init(maxNewTokens: Int64? = nil, temperature: Double? = nil, topK: Double? = nil, topP: Double? = nil) {
            self.maxNewTokens = maxNewTokens
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
        }
    }
}
