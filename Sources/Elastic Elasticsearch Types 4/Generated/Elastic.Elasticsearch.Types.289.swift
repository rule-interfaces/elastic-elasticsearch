public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKuromojiAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.TypeValue
        public var userDictionaryRules: [String]?
        public var lenient: Bool?
        public var mode: Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.Mode?
        public var userDictionary: String?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?
        public var stopwordsCase: Bool?

        public init(
            userDictionaryRules: [String]? = nil,
            lenient: Bool? = nil,
            mode: Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.Mode? = nil,
            userDictionary: String? = nil,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil,
            stopwordsPath: String? = nil,
            stopwordsCase: Bool? = nil
        ) {
            self.userDictionaryRules = userDictionaryRules
            self.lenient = lenient
            self.mode = mode
            self.userDictionary = userDictionary
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
            self.type = .kuromoji
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.TypeValue,
            userDictionaryRules: [String]?,
            lenient: Bool?,
            mode: Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.Mode?,
            userDictionary: String?,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords?,
            stopwordsPath: String?,
            stopwordsCase: Bool?
        ) {
            self.type = type
            self.userDictionaryRules = userDictionaryRules
            self.lenient = lenient
            self.mode = mode
            self.userDictionary = userDictionary
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKuromojiAnalyzer.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "search": .search
            case "extended": .extended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .search: "search"
        case .extended: "extended"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kuromoji
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiAnalyzer {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case search
        case extended
        case other(String)
    }
}
