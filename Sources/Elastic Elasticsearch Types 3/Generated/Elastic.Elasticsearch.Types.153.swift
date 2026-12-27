import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslMultiMatchQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var analyzer: String?
        public var autoGenerateSynonymsPhraseQuery: Bool?
        public var cutoffFrequency: Double?
        public var fields: Elastic.Elasticsearch.Fields?
        public var fuzziness: Elastic.Elasticsearch.Fuzziness?
        public var fuzzyRewrite: String?
        public var fuzzyTranspositions: Bool?
        public var lenient: Bool?
        public var maxExpansions: Int64?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?
        public var `operator`: Elastic.Elasticsearch.QueryDslMultiMatchQuery.Operator?
        public var prefixLength: Int64?
        public var slop: Int64?
        public var tieBreaker: Double?
        public var type: Elastic.Elasticsearch.QueryDslMultiMatchQuery.TypeValue?
        public var zeroTermsQuery: Elastic.Elasticsearch.QueryDslMultiMatchQuery.ZeroTermsQuery?

        public init(
            query: String,
            boost: Double? = nil,
            name: String? = nil,
            analyzer: String? = nil,
            autoGenerateSynonymsPhraseQuery: Bool? = nil,
            cutoffFrequency: Double? = nil,
            fields: Elastic.Elasticsearch.Fields? = nil,
            fuzziness: Elastic.Elasticsearch.Fuzziness? = nil,
            fuzzyRewrite: String? = nil,
            fuzzyTranspositions: Bool? = nil,
            lenient: Bool? = nil,
            maxExpansions: Int64? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil,
            operator: Elastic.Elasticsearch.QueryDslMultiMatchQuery.Operator? = nil,
            prefixLength: Int64? = nil,
            slop: Int64? = nil,
            tieBreaker: Double? = nil,
            type: Elastic.Elasticsearch.QueryDslMultiMatchQuery.TypeValue? = nil,
            zeroTermsQuery: Elastic.Elasticsearch.QueryDslMultiMatchQuery.ZeroTermsQuery? = nil
        ) {
            self.query = query
            self.boost = boost
            self.name = name
            self.analyzer = analyzer
            self.autoGenerateSynonymsPhraseQuery = autoGenerateSynonymsPhraseQuery
            self.cutoffFrequency = cutoffFrequency
            self.fields = fields
            self.fuzziness = fuzziness
            self.fuzzyRewrite = fuzzyRewrite
            self.fuzzyTranspositions = fuzzyTranspositions
            self.lenient = lenient
            self.maxExpansions = maxExpansions
            self.minimumShouldMatch = minimumShouldMatch
            self.`operator` = `operator`
            self.prefixLength = prefixLength
            self.slop = slop
            self.tieBreaker = tieBreaker
            self.type = type
            self.zeroTermsQuery = zeroTermsQuery
        }
    }
}

extension Elastic.Elasticsearch.QueryDslMultiMatchQuery.Operator {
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

extension Elastic.Elasticsearch.QueryDslMultiMatchQuery.TypeValue {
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

extension Elastic.Elasticsearch.QueryDslMultiMatchQuery.ZeroTermsQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslMultiMatchQuery {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case and2
        case or
        case or2
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslMultiMatchQuery {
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

extension Elastic.Elasticsearch.QueryDslMultiMatchQuery {
    public enum ZeroTermsQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case other(String)
    }
}
