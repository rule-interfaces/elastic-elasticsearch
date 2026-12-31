public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisNGramTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisNGramTokenizer.TypeValue
        public var version: String?
        public var customTokenChars: String?
        public var maxGram: Int64?
        public var minGram: Int64?
        public var tokenChars: [Elastic.Elasticsearch.AnalysisNGramTokenizer.TokenChars]?

        public init(
            version: String? = nil,
            customTokenChars: String? = nil,
            maxGram: Int64? = nil,
            minGram: Int64? = nil,
            tokenChars: [Elastic.Elasticsearch.AnalysisNGramTokenizer.TokenChars]? = nil
        ) {
            self.version = version
            self.customTokenChars = customTokenChars
            self.maxGram = maxGram
            self.minGram = minGram
            self.tokenChars = tokenChars
            self.type = .ngram
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisNGramTokenizer.TypeValue,
            version: String?,
            customTokenChars: String?,
            maxGram: Int64?,
            minGram: Int64?,
            tokenChars: [Elastic.Elasticsearch.AnalysisNGramTokenizer.TokenChars]?
        ) {
            self.type = type
            self.version = version
            self.customTokenChars = customTokenChars
            self.maxGram = maxGram
            self.minGram = minGram
            self.tokenChars = tokenChars
        }
    }
}

extension Elastic.Elasticsearch.AnalysisNGramTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisNGramTokenizer.TokenChars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "letter": .letter
            case "digit": .digit
            case "whitespace": .whitespace
            case "punctuation": .punctuation
            case "symbol": .symbol
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .letter: "letter"
        case .digit: "digit"
        case .whitespace: "whitespace"
        case .punctuation: "punctuation"
        case .symbol: "symbol"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisNGramTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ngram
    }
}

extension Elastic.Elasticsearch.AnalysisNGramTokenizer {
    public enum TokenChars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case letter
        case digit
        case whitespace
        case punctuation
        case symbol
        case custom
        case other(String)
    }
}
