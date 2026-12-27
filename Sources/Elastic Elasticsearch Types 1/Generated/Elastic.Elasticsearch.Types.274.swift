public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisStemmerTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisStemmerTokenFilter.TypeValue
        public var version: String?
        public var language: String?

        public init(version: String? = nil, language: String? = nil) {
            self.version = version
            self.language = language
            self.type = .stemmer
        }

        private init(type: Elastic.Elasticsearch.AnalysisStemmerTokenFilter.TypeValue, version: String?, language: String?) {
            self.type = type
            self.version = version
            self.language = language
        }
    }
}

extension Elastic.Elasticsearch.AnalysisStemmerTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisStemmerTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stemmer
    }
}
