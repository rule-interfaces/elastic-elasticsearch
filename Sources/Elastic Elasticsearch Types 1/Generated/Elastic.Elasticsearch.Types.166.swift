public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCspRegion: Hashable, Sendable, JSON.Coded {
        public var csp: String
        public var region: String

        public init(csp: String, region: String) {
            self.csp = csp
            self.region = region
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDocumentExtractionResult: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var format: String
        public var metadata: [String: JSON]?

        public init(content: String, format: String, metadata: [String: JSON]? = nil) {
            self.content = content
            self.format = format
            self.metadata = metadata
        }
    }
}
