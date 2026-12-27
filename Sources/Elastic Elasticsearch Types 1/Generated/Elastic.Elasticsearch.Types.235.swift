public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisCjkBigramTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.TypeValue
        public var version: String?
        public var ignoredScripts: [Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.IgnoredScripts]?
        public var outputUnigrams: Bool?

        public init(version: String? = nil, ignoredScripts: [Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.IgnoredScripts]? = nil, outputUnigrams: Bool? = nil) {
            self.version = version
            self.ignoredScripts = ignoredScripts
            self.outputUnigrams = outputUnigrams
            self.type = .cjkBigram
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.TypeValue,
            version: String?,
            ignoredScripts: [Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.IgnoredScripts]?,
            outputUnigrams: Bool?
        ) {
            self.type = type
            self.version = version
            self.ignoredScripts = ignoredScripts
            self.outputUnigrams = outputUnigrams
        }
    }
}

extension Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter.IgnoredScripts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "han": .han
            case "hangul": .hangul
            case "hiragana": .hiragana
            case "katakana": .katakana
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .han: "han"
        case .hangul: "hangul"
        case .hiragana: "hiragana"
        case .katakana: "katakana"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cjkBigram = "cjk_bigram"
    }
}

extension Elastic.Elasticsearch.AnalysisCjkBigramTokenFilter {
    public enum IgnoredScripts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case han
        case hangul
        case hiragana
        case katakana
        case other(String)
    }
}
