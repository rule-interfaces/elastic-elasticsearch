public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsHighlight: Hashable, Sendable, JSON.Coded {
        public var maxAnalyzedOffset: Int64?

        public init(maxAnalyzedOffset: Int64? = nil) {
            self.maxAnalyzedOffset = maxAnalyzedOffset
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexVersioning: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var createdString: String?

        public init(created: String? = nil, createdString: String? = nil) {
            self.created = created
            self.createdString = createdString
        }
    }
}
