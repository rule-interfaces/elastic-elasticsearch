public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisCommonGramsTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.TypeValue
        public var version: String?
        public var commonWords: Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.CommonWords?
        public var commonWordsPath: String?
        public var ignoreCase: Bool?
        public var queryMode: Bool?

        public init(
            version: String? = nil,
            commonWords: Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.CommonWords? = nil,
            commonWordsPath: String? = nil,
            ignoreCase: Bool? = nil,
            queryMode: Bool? = nil
        ) {
            self.version = version
            self.commonWords = commonWords
            self.commonWordsPath = commonWordsPath
            self.ignoreCase = ignoreCase
            self.queryMode = queryMode
            self.type = .commonGrams
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.TypeValue,
            version: String?,
            commonWords: Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.CommonWords?,
            commonWordsPath: String?,
            ignoreCase: Bool?,
            queryMode: Bool?
        ) {
            self.type = type
            self.version = version
            self.commonWords = commonWords
            self.commonWordsPath = commonWordsPath
            self.ignoreCase = ignoreCase
            self.queryMode = queryMode
        }
    }
}

extension Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter.CommonWords {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commonGrams = "common_grams"
    }
}

extension Elastic.Elasticsearch.AnalysisCommonGramsTokenFilter {
    public enum CommonWords: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
