public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceHuggingFaceTaskSettings: Hashable, Sendable, JSON.Coded {
        public var returnDocuments: Bool?
        public var topN: Int64?

        public init(returnDocuments: Bool? = nil, topN: Int64? = nil) {
            self.returnDocuments = returnDocuments
            self.topN = topN
        }
    }
}
