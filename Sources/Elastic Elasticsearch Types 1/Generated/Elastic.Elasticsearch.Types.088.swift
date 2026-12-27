public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceContextualAITaskSettings: Hashable, Sendable, JSON.Coded {
        public var instruction: String?
        public var topK: Int64?

        public init(instruction: String? = nil, topK: Int64? = nil) {
            self.instruction = instruction
            self.topK = topK
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDeepSeekServiceSettings: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var modelId: String
        public var url: String?

        public init(apiKey: String, modelId: String, url: String? = nil) {
            self.apiKey = apiKey
            self.modelId = modelId
            self.url = url
        }
    }
}
