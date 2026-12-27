import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslQueryStringQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var allowLeadingWildcard: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var autoGenerateSynonymsPhraseQuery: Bool?
        public var defaultField: String?
        public var defaultOperator: Elastic.Elasticsearch.QueryDslQueryStringQuery.DefaultOperator?
        public var enablePositionIncrements: Bool?
        public var escape: Bool?
        public var fields: [String]?
        public var fuzziness: Elastic.Elasticsearch.Fuzziness?
        public var fuzzyMaxExpansions: Int64?
        public var fuzzyPrefixLength: Int64?
        public var fuzzyRewrite: String?
        public var fuzzyTranspositions: Bool?
        public var lenient: Bool?
        public var maxDeterminizedStates: Int64?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?
        public var phraseSlop: Double?
        public var quoteAnalyzer: String?
        public var quoteFieldSuffix: String?
        public var rewrite: String?
        public var tieBreaker: Double?
        public var timeZone: String?
        public var type: Elastic.Elasticsearch.QueryDslQueryStringQuery.TypeValue?

        public init(
            query: String,
            boost: Double? = nil,
            name: String? = nil,
            allowLeadingWildcard: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            autoGenerateSynonymsPhraseQuery: Bool? = nil,
            defaultField: String? = nil,
            defaultOperator: Elastic.Elasticsearch.QueryDslQueryStringQuery.DefaultOperator? = nil,
            enablePositionIncrements: Bool? = nil,
            escape: Bool? = nil,
            fields: [String]? = nil,
            fuzziness: Elastic.Elasticsearch.Fuzziness? = nil,
            fuzzyMaxExpansions: Int64? = nil,
            fuzzyPrefixLength: Int64? = nil,
            fuzzyRewrite: String? = nil,
            fuzzyTranspositions: Bool? = nil,
            lenient: Bool? = nil,
            maxDeterminizedStates: Int64? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil,
            phraseSlop: Double? = nil,
            quoteAnalyzer: String? = nil,
            quoteFieldSuffix: String? = nil,
            rewrite: String? = nil,
            tieBreaker: Double? = nil,
            timeZone: String? = nil,
            type: Elastic.Elasticsearch.QueryDslQueryStringQuery.TypeValue? = nil
        ) {
            self.query = query
            self.boost = boost
            self.name = name
            self.allowLeadingWildcard = allowLeadingWildcard
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.autoGenerateSynonymsPhraseQuery = autoGenerateSynonymsPhraseQuery
            self.defaultField = defaultField
            self.defaultOperator = defaultOperator
            self.enablePositionIncrements = enablePositionIncrements
            self.escape = escape
            self.fields = fields
            self.fuzziness = fuzziness
            self.fuzzyMaxExpansions = fuzzyMaxExpansions
            self.fuzzyPrefixLength = fuzzyPrefixLength
            self.fuzzyRewrite = fuzzyRewrite
            self.fuzzyTranspositions = fuzzyTranspositions
            self.lenient = lenient
            self.maxDeterminizedStates = maxDeterminizedStates
            self.minimumShouldMatch = minimumShouldMatch
            self.phraseSlop = phraseSlop
            self.quoteAnalyzer = quoteAnalyzer
            self.quoteFieldSuffix = quoteFieldSuffix
            self.rewrite = rewrite
            self.tieBreaker = tieBreaker
            self.timeZone = timeZone
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.QueryDslQueryStringQuery.DefaultOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "AND": .and2
            case "or": .or
            case "OR": .or2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .and2: "AND"
        case .or: "or"
        case .or2: "OR"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslQueryStringQuery.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "best_fields": .bestFields
            case "most_fields": .mostFields
            case "cross_fields": .crossFields
            case "phrase": .phrase
            case "phrase_prefix": .phrasePrefix
            case "bool_prefix": .boolPrefix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bestFields: "best_fields"
        case .mostFields: "most_fields"
        case .crossFields: "cross_fields"
        case .phrase: "phrase"
        case .phrasePrefix: "phrase_prefix"
        case .boolPrefix: "bool_prefix"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslQueryStringQuery {
    public enum DefaultOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case and2
        case or
        case or2
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslQueryStringQuery {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bestFields
        case mostFields
        case crossFields
        case phrase
        case phrasePrefix
        case boolPrefix
        case other(String)
    }
}
