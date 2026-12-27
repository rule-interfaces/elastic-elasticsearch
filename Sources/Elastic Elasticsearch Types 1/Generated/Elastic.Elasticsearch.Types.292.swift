public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisCharGroupTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisCharGroupTokenizer.TypeValue
        public var tokenizeOnChars: [String]
        public var version: String?
        public var maxTokenLength: Int64?

        public init(tokenizeOnChars: [String], version: String? = nil, maxTokenLength: Int64? = nil) {
            self.tokenizeOnChars = tokenizeOnChars
            self.version = version
            self.maxTokenLength = maxTokenLength
            self.type = .charGroup
        }

        private init(type: Elastic.Elasticsearch.AnalysisCharGroupTokenizer.TypeValue, tokenizeOnChars: [String], version: String?, maxTokenLength: Int64?) {
            self.type = type
            self.tokenizeOnChars = tokenizeOnChars
            self.version = version
            self.maxTokenLength = maxTokenLength
        }
    }
}

extension Elastic.Elasticsearch.AnalysisCharGroupTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisCharGroupTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case charGroup = "char_group"
    }
}
