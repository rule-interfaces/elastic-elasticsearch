public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisDictionaryDecompounderTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisDictionaryDecompounderTokenFilter.TypeValue
        public var version: String?
        public var maxSubwordSize: Int64?
        public var minSubwordSize: Int64?
        public var minWordSize: Int64?
        public var onlyLongestMatch: Bool?
        public var wordList: [String]?
        public var wordListPath: String?

        public init(
            version: String? = nil,
            maxSubwordSize: Int64? = nil,
            minSubwordSize: Int64? = nil,
            minWordSize: Int64? = nil,
            onlyLongestMatch: Bool? = nil,
            wordList: [String]? = nil,
            wordListPath: String? = nil
        ) {
            self.version = version
            self.maxSubwordSize = maxSubwordSize
            self.minSubwordSize = minSubwordSize
            self.minWordSize = minWordSize
            self.onlyLongestMatch = onlyLongestMatch
            self.wordList = wordList
            self.wordListPath = wordListPath
            self.type = .dictionaryDecompounder
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisDictionaryDecompounderTokenFilter.TypeValue,
            version: String?,
            maxSubwordSize: Int64?,
            minSubwordSize: Int64?,
            minWordSize: Int64?,
            onlyLongestMatch: Bool?,
            wordList: [String]?,
            wordListPath: String?
        ) {
            self.type = type
            self.version = version
            self.maxSubwordSize = maxSubwordSize
            self.minSubwordSize = minSubwordSize
            self.minWordSize = minWordSize
            self.onlyLongestMatch = onlyLongestMatch
            self.wordList = wordList
            self.wordListPath = wordListPath
        }
    }
}

extension Elastic.Elasticsearch.AnalysisDictionaryDecompounderTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisDictionaryDecompounderTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dictionaryDecompounder = "dictionary_decompounder"
    }
}
