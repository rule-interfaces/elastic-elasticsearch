public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisNoriTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisNoriTokenizer.TypeValue
        public var version: String?
        public var decompoundMode: Elastic.Elasticsearch.AnalysisNoriTokenizer.DecompoundMode?
        public var discardPunctuation: Bool?
        public var userDictionary: String?
        public var userDictionaryRules: [String]?

        public init(
            version: String? = nil,
            decompoundMode: Elastic.Elasticsearch.AnalysisNoriTokenizer.DecompoundMode? = nil,
            discardPunctuation: Bool? = nil,
            userDictionary: String? = nil,
            userDictionaryRules: [String]? = nil
        ) {
            self.version = version
            self.decompoundMode = decompoundMode
            self.discardPunctuation = discardPunctuation
            self.userDictionary = userDictionary
            self.userDictionaryRules = userDictionaryRules
            self.type = .noriTokenizer
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisNoriTokenizer.TypeValue,
            version: String?,
            decompoundMode: Elastic.Elasticsearch.AnalysisNoriTokenizer.DecompoundMode?,
            discardPunctuation: Bool?,
            userDictionary: String?,
            userDictionaryRules: [String]?
        ) {
            self.type = type
            self.version = version
            self.decompoundMode = decompoundMode
            self.discardPunctuation = discardPunctuation
            self.userDictionary = userDictionary
            self.userDictionaryRules = userDictionaryRules
        }
    }
}

extension Elastic.Elasticsearch.AnalysisNoriTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisNoriTokenizer.DecompoundMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "discard": .discard
            case "none": .none
            case "mixed": .mixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discard: "discard"
        case .none: "none"
        case .mixed: "mixed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisNoriTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noriTokenizer = "nori_tokenizer"
    }
}

extension Elastic.Elasticsearch.AnalysisNoriTokenizer {
    public enum DecompoundMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discard
        case none
        case mixed
        case other(String)
    }
}
