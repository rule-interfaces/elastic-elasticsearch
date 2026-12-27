public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAzureAiStudioTaskSettings: Hashable, Sendable, JSON.Coded {
        public var doSample: Double?
        public var maxNewTokens: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var returnDocuments: Bool?
        public var topN: Int64?

        public init(doSample: Double? = nil, maxNewTokens: Int64? = nil, temperature: Double? = nil, topP: Double? = nil, user: String? = nil, returnDocuments: Bool? = nil, topN: Int64? = nil) {
            self.doSample = doSample
            self.maxNewTokens = maxNewTokens
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.returnDocuments = returnDocuments
            self.topN = topN
        }
    }
}
