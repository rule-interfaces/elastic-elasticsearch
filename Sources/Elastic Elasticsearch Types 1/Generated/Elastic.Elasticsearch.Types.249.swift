public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisHunspellTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisHunspellTokenFilter.TypeValue
        public var locale: String
        public var version: String?
        public var dedup: Bool?
        public var dictionary: String?
        public var longestOnly: Bool?

        public init(locale: String, version: String? = nil, dedup: Bool? = nil, dictionary: String? = nil, longestOnly: Bool? = nil) {
            self.locale = locale
            self.version = version
            self.dedup = dedup
            self.dictionary = dictionary
            self.longestOnly = longestOnly
            self.type = .hunspell
        }

        private init(type: Elastic.Elasticsearch.AnalysisHunspellTokenFilter.TypeValue, locale: String, version: String?, dedup: Bool?, dictionary: String?, longestOnly: Bool?) {
            self.type = type
            self.locale = locale
            self.version = version
            self.dedup = dedup
            self.dictionary = dictionary
            self.longestOnly = longestOnly
        }
    }
}

extension Elastic.Elasticsearch.AnalysisHunspellTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisHunspellTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hunspell
    }
}
