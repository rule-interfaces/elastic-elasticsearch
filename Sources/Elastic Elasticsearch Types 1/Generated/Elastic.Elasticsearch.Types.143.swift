public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAnalyzeCharFilterDetail: Hashable, Sendable, JSON.Coded {
        public var filteredText: [String]
        public var name: String

        public init(filteredText: [String], name: String) {
            self.filteredText = filteredText
            self.name = name
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFailureStoreLifecycle: Hashable, Sendable, JSON.Coded {
        public var dataRetention: String?
        public var enabled: Bool?

        public init(dataRetention: String? = nil, enabled: Bool? = nil) {
            self.dataRetention = dataRetention
            self.enabled = enabled
        }
    }
}
