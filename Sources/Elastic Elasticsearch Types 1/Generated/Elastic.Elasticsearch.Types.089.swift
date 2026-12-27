public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceElasticsearchTaskSettings: Hashable, Sendable, JSON.Coded {
        public var returnDocuments: Bool?

        public init(returnDocuments: Bool? = nil) {
            self.returnDocuments = returnDocuments
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceFireworksAITaskSettings: Hashable, Sendable, JSON.Coded {
        public var user: String?
        public var headers: [String: String]?

        public init(user: String? = nil, headers: [String: String]? = nil) {
            self.user = user
            self.headers = headers
        }
    }
}
