public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisHyphenationDecompounderTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisHyphenationDecompounderTokenFilter.TypeValue
        public var hyphenationPatternsPath: String
        public var version: String?
        public var maxSubwordSize: Int64?
        public var minSubwordSize: Int64?
        public var minWordSize: Int64?
        public var onlyLongestMatch: Bool?
        public var wordList: [String]?
        public var wordListPath: String?
        public var noSubMatches: Bool?
        public var noOverlappingMatches: Bool?

        public init(
            hyphenationPatternsPath: String,
            version: String? = nil,
            maxSubwordSize: Int64? = nil,
            minSubwordSize: Int64? = nil,
            minWordSize: Int64? = nil,
            onlyLongestMatch: Bool? = nil,
            wordList: [String]? = nil,
            wordListPath: String? = nil,
            noSubMatches: Bool? = nil,
            noOverlappingMatches: Bool? = nil
        ) {
            self.hyphenationPatternsPath = hyphenationPatternsPath
            self.version = version
            self.maxSubwordSize = maxSubwordSize
            self.minSubwordSize = minSubwordSize
            self.minWordSize = minWordSize
            self.onlyLongestMatch = onlyLongestMatch
            self.wordList = wordList
            self.wordListPath = wordListPath
            self.noSubMatches = noSubMatches
            self.noOverlappingMatches = noOverlappingMatches
            self.type = .hyphenationDecompounder
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisHyphenationDecompounderTokenFilter.TypeValue,
            hyphenationPatternsPath: String,
            version: String?,
            maxSubwordSize: Int64?,
            minSubwordSize: Int64?,
            minWordSize: Int64?,
            onlyLongestMatch: Bool?,
            wordList: [String]?,
            wordListPath: String?,
            noSubMatches: Bool?,
            noOverlappingMatches: Bool?
        ) {
            self.type = type
            self.hyphenationPatternsPath = hyphenationPatternsPath
            self.version = version
            self.maxSubwordSize = maxSubwordSize
            self.minSubwordSize = minSubwordSize
            self.minWordSize = minWordSize
            self.onlyLongestMatch = onlyLongestMatch
            self.wordList = wordList
            self.wordListPath = wordListPath
            self.noSubMatches = noSubMatches
            self.noOverlappingMatches = noOverlappingMatches
        }
    }
}

extension Elastic.Elasticsearch.AnalysisHyphenationDecompounderTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisHyphenationDecompounderTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hyphenationDecompounder = "hyphenation_decompounder"
    }
}
