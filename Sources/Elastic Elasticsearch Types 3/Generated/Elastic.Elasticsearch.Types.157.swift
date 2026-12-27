import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSimpleQueryStringQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var autoGenerateSynonymsPhraseQuery: Bool?
        public var defaultOperator: Elastic.Elasticsearch.QueryDslSimpleQueryStringQuery.DefaultOperator?
        public var fields: [String]?
        public var flags: Elastic.Elasticsearch.QueryDslSimpleQueryStringFlags?
        public var fuzzyMaxExpansions: Int64?
        public var fuzzyPrefixLength: Int64?
        public var fuzzyTranspositions: Bool?
        public var lenient: Bool?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?
        public var quoteFieldSuffix: String?

        public init(
            query: String,
            boost: Double? = nil,
            name: String? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            autoGenerateSynonymsPhraseQuery: Bool? = nil,
            defaultOperator: Elastic.Elasticsearch.QueryDslSimpleQueryStringQuery.DefaultOperator? = nil,
            fields: [String]? = nil,
            flags: Elastic.Elasticsearch.QueryDslSimpleQueryStringFlags? = nil,
            fuzzyMaxExpansions: Int64? = nil,
            fuzzyPrefixLength: Int64? = nil,
            fuzzyTranspositions: Bool? = nil,
            lenient: Bool? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil,
            quoteFieldSuffix: String? = nil
        ) {
            self.query = query
            self.boost = boost
            self.name = name
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.autoGenerateSynonymsPhraseQuery = autoGenerateSynonymsPhraseQuery
            self.defaultOperator = defaultOperator
            self.fields = fields
            self.flags = flags
            self.fuzzyMaxExpansions = fuzzyMaxExpansions
            self.fuzzyPrefixLength = fuzzyPrefixLength
            self.fuzzyTranspositions = fuzzyTranspositions
            self.lenient = lenient
            self.minimumShouldMatch = minimumShouldMatch
            self.quoteFieldSuffix = quoteFieldSuffix
        }
    }
}

extension Elastic.Elasticsearch.QueryDslSimpleQueryStringQuery.DefaultOperator {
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

extension Elastic.Elasticsearch.QueryDslSimpleQueryStringQuery {
    public enum DefaultOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case and2
        case or
        case or2
        case other(String)
    }
}
