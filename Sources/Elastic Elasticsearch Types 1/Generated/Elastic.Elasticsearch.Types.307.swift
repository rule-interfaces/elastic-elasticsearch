public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKuromojiTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKuromojiTokenizer.TypeValue
        public var mode: Elastic.Elasticsearch.AnalysisKuromojiTokenizer.Mode
        public var version: String?
        public var discardPunctuation: Bool?
        public var nbestCost: Int64?
        public var nbestExamples: String?
        public var userDictionary: String?
        public var userDictionaryRules: [String]?
        public var discardCompoundToken: Bool?
        public var lenient: Bool?

        public init(
            mode: Elastic.Elasticsearch.AnalysisKuromojiTokenizer.Mode,
            version: String? = nil,
            discardPunctuation: Bool? = nil,
            nbestCost: Int64? = nil,
            nbestExamples: String? = nil,
            userDictionary: String? = nil,
            userDictionaryRules: [String]? = nil,
            discardCompoundToken: Bool? = nil,
            lenient: Bool? = nil
        ) {
            self.mode = mode
            self.version = version
            self.discardPunctuation = discardPunctuation
            self.nbestCost = nbestCost
            self.nbestExamples = nbestExamples
            self.userDictionary = userDictionary
            self.userDictionaryRules = userDictionaryRules
            self.discardCompoundToken = discardCompoundToken
            self.lenient = lenient
            self.type = .kuromojiTokenizer
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisKuromojiTokenizer.TypeValue,
            mode: Elastic.Elasticsearch.AnalysisKuromojiTokenizer.Mode,
            version: String?,
            discardPunctuation: Bool?,
            nbestCost: Int64?,
            nbestExamples: String?,
            userDictionary: String?,
            userDictionaryRules: [String]?,
            discardCompoundToken: Bool?,
            lenient: Bool?
        ) {
            self.type = type
            self.mode = mode
            self.version = version
            self.discardPunctuation = discardPunctuation
            self.nbestCost = nbestCost
            self.nbestExamples = nbestExamples
            self.userDictionary = userDictionary
            self.userDictionaryRules = userDictionaryRules
            self.discardCompoundToken = discardCompoundToken
            self.lenient = lenient
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKuromojiTokenizer.Mode {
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

extension Elastic.Elasticsearch.AnalysisKuromojiTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kuromojiTokenizer = "kuromoji_tokenizer"
    }
}

extension Elastic.Elasticsearch.AnalysisKuromojiTokenizer {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case search
        case extended
        case other(String)
    }
}
