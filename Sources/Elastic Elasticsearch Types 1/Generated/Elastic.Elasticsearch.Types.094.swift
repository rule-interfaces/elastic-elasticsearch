public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceVoyageAITaskSettings: Hashable, Sendable, JSON.Coded {
        public var inputType: String?
        public var returnDocuments: Bool?
        public var topK: Int64?
        public var truncation: Bool?

        public init(inputType: String? = nil, returnDocuments: Bool? = nil, topK: Int64? = nil, truncation: Bool? = nil) {
            self.inputType = inputType
            self.returnDocuments = returnDocuments
            self.topK = topK
            self.truncation = truncation
        }
    }
}
