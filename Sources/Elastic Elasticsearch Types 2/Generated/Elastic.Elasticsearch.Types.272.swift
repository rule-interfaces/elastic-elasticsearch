public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisWordDelimiterTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisWordDelimiterTokenFilter.TypeValue
        public var version: String?
        public var catenateAll: Bool?
        public var catenateNumbers: Bool?
        public var catenateWords: Bool?
        public var generateNumberParts: Bool?
        public var generateWordParts: Bool?
        public var preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?
        public var protectedWords: [String]?
        public var protectedWordsPath: String?
        public var splitOnCaseChange: Bool?
        public var splitOnNumerics: Bool?
        public var stemEnglishPossessive: Bool?
        public var typeTable: [String]?
        public var typeTablePath: String?

        public init(
            version: String? = nil,
            catenateAll: Bool? = nil,
            catenateNumbers: Bool? = nil,
            catenateWords: Bool? = nil,
            generateNumberParts: Bool? = nil,
            generateWordParts: Bool? = nil,
            preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean? = nil,
            protectedWords: [String]? = nil,
            protectedWordsPath: String? = nil,
            splitOnCaseChange: Bool? = nil,
            splitOnNumerics: Bool? = nil,
            stemEnglishPossessive: Bool? = nil,
            typeTable: [String]? = nil,
            typeTablePath: String? = nil
        ) {
            self.version = version
            self.catenateAll = catenateAll
            self.catenateNumbers = catenateNumbers
            self.catenateWords = catenateWords
            self.generateNumberParts = generateNumberParts
            self.generateWordParts = generateWordParts
            self.preserveOriginal = preserveOriginal
            self.protectedWords = protectedWords
            self.protectedWordsPath = protectedWordsPath
            self.splitOnCaseChange = splitOnCaseChange
            self.splitOnNumerics = splitOnNumerics
            self.stemEnglishPossessive = stemEnglishPossessive
            self.typeTable = typeTable
            self.typeTablePath = typeTablePath
            self.type = .wordDelimiter
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisWordDelimiterTokenFilter.TypeValue,
            version: String?,
            catenateAll: Bool?,
            catenateNumbers: Bool?,
            catenateWords: Bool?,
            generateNumberParts: Bool?,
            generateWordParts: Bool?,
            preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?,
            protectedWords: [String]?,
            protectedWordsPath: String?,
            splitOnCaseChange: Bool?,
            splitOnNumerics: Bool?,
            stemEnglishPossessive: Bool?,
            typeTable: [String]?,
            typeTablePath: String?
        ) {
            self.type = type
            self.version = version
            self.catenateAll = catenateAll
            self.catenateNumbers = catenateNumbers
            self.catenateWords = catenateWords
            self.generateNumberParts = generateNumberParts
            self.generateWordParts = generateWordParts
            self.preserveOriginal = preserveOriginal
            self.protectedWords = protectedWords
            self.protectedWordsPath = protectedWordsPath
            self.splitOnCaseChange = splitOnCaseChange
            self.splitOnNumerics = splitOnNumerics
            self.stemEnglishPossessive = stemEnglishPossessive
            self.typeTable = typeTable
            self.typeTablePath = typeTablePath
        }
    }
}

extension Elastic.Elasticsearch.AnalysisWordDelimiterTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisWordDelimiterTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wordDelimiter = "word_delimiter"
    }
}
