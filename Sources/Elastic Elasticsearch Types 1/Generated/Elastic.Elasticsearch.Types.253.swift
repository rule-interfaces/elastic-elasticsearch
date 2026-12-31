public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKeywordMarkerTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.TypeValue
        public var version: String?
        public var ignoreCase: Bool?
        public var keywords: Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.Keywords?
        public var keywordsPath: String?
        public var keywordsPattern: String?

        public init(
            version: String? = nil,
            ignoreCase: Bool? = nil,
            keywords: Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.Keywords? = nil,
            keywordsPath: String? = nil,
            keywordsPattern: String? = nil
        ) {
            self.version = version
            self.ignoreCase = ignoreCase
            self.keywords = keywords
            self.keywordsPath = keywordsPath
            self.keywordsPattern = keywordsPattern
            self.type = .keywordMarker
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.TypeValue,
            version: String?,
            ignoreCase: Bool?,
            keywords: Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.Keywords?,
            keywordsPath: String?,
            keywordsPattern: String?
        ) {
            self.type = type
            self.version = version
            self.ignoreCase = ignoreCase
            self.keywords = keywords
            self.keywordsPath = keywordsPath
            self.keywordsPattern = keywordsPattern
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter.Keywords {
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

extension Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keywordMarker = "keyword_marker"
    }
}

extension Elastic.Elasticsearch.AnalysisKeywordMarkerTokenFilter {
    public enum Keywords: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
