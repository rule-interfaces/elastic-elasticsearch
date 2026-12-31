public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKeepWordsTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKeepWordsTokenFilter.TypeValue
        public var version: String?
        public var keepWords: [String]?
        public var keepWordsCase: Bool?
        public var keepWordsPath: String?

        public init(version: String? = nil, keepWords: [String]? = nil, keepWordsCase: Bool? = nil, keepWordsPath: String? = nil) {
            self.version = version
            self.keepWords = keepWords
            self.keepWordsCase = keepWordsCase
            self.keepWordsPath = keepWordsPath
            self.type = .keep
        }

        private init(type: Elastic.Elasticsearch.AnalysisKeepWordsTokenFilter.TypeValue, version: String?, keepWords: [String]?, keepWordsCase: Bool?, keepWordsPath: String?) {
            self.type = type
            self.version = version
            self.keepWords = keepWords
            self.keepWordsCase = keepWordsCase
            self.keepWordsPath = keepWordsPath
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKeepWordsTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKeepWordsTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keep
    }
}
