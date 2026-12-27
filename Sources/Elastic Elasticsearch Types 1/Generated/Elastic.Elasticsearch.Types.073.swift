public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSimulateTemplateOverlapping: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var indexPatterns: [String]

        public init(name: String, indexPatterns: [String]) {
            self.name = name
            self.indexPatterns = indexPatterns
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamVisibility: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool?
        public var allowCustomRouting: Bool?
        public var failureStore: Bool?

        public init(hidden: Bool? = nil, allowCustomRouting: Bool? = nil, failureStore: Bool? = nil) {
            self.hidden = hidden
            self.allowCustomRouting = allowCustomRouting
            self.failureStore = failureStore
        }
    }
}
