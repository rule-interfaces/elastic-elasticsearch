public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceOpenAITaskSettings: Hashable, Sendable, JSON.Coded {
        public var user: String?
        public var headers: [String: String]?

        public init(user: String? = nil, headers: [String: String]? = nil) {
            self.user = user
            self.headers = headers
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceOpenShiftAiTaskSettings: Hashable, Sendable, JSON.Coded {
        public var returnDocuments: Bool?
        public var topN: Int64?

        public init(returnDocuments: Bool? = nil, topN: Int64? = nil) {
            self.returnDocuments = returnDocuments
            self.topN = topN
        }
    }
}
