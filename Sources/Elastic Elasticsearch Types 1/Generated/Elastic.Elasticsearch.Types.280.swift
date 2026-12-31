public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKuromojiStemmerTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKuromojiStemmerTokenFilter.TypeValue
        public var minimumLength: Int64
        public var version: String?

        public init(minimumLength: Int64, version: String? = nil) {
            self.minimumLength = minimumLength
            self.version = version
            self.type = .kuromojiStemmer
        }

        private init(type: Elastic.Elasticsearch.AnalysisKuromojiStemmerTokenFilter.TypeValue, minimumLength: Int64, version: String?) {
            self.type = type
            self.minimumLength = minimumLength
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiStemmerTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKuromojiStemmerTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kuromojiStemmer = "kuromoji_stemmer"
    }
}
