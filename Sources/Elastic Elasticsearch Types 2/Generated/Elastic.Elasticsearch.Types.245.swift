public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTermSuggester: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var analyzer: String?
        public var size: Int64?
        public var lowercaseTerms: Bool?
        public var maxEdits: Int64?
        public var maxInspections: Int64?
        public var maxTermFreq: Double?
        public var minDocFreq: Double?
        public var minWordLength: Int64?
        public var prefixLength: Int64?
        public var shardSize: Int64?
        public var sort: Elastic.Elasticsearch.SearchTermSuggester.Sort?
        public var stringDistance: Elastic.Elasticsearch.SearchTermSuggester.StringDistance?
        public var suggestMode: Elastic.Elasticsearch.SearchTermSuggester.SuggestMode?

        public init(
            field: String,
            analyzer: String? = nil,
            size: Int64? = nil,
            lowercaseTerms: Bool? = nil,
            maxEdits: Int64? = nil,
            maxInspections: Int64? = nil,
            maxTermFreq: Double? = nil,
            minDocFreq: Double? = nil,
            minWordLength: Int64? = nil,
            prefixLength: Int64? = nil,
            shardSize: Int64? = nil,
            sort: Elastic.Elasticsearch.SearchTermSuggester.Sort? = nil,
            stringDistance: Elastic.Elasticsearch.SearchTermSuggester.StringDistance? = nil,
            suggestMode: Elastic.Elasticsearch.SearchTermSuggester.SuggestMode? = nil
        ) {
            self.field = field
            self.analyzer = analyzer
            self.size = size
            self.lowercaseTerms = lowercaseTerms
            self.maxEdits = maxEdits
            self.maxInspections = maxInspections
            self.maxTermFreq = maxTermFreq
            self.minDocFreq = minDocFreq
            self.minWordLength = minWordLength
            self.prefixLength = prefixLength
            self.shardSize = shardSize
            self.sort = sort
            self.stringDistance = stringDistance
            self.suggestMode = suggestMode
        }
    }
}

extension Elastic.Elasticsearch.SearchTermSuggester.Sort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "score": .score
            case "frequency": .frequency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .score: "score"
        case .frequency: "frequency"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchTermSuggester.StringDistance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "damerau_levenshtein": .damerauLevenshtein
            case "levenshtein": .levenshtein
            case "jaro_winkler": .jaroWinkler
            case "ngram": .ngram
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .damerauLevenshtein: "damerau_levenshtein"
        case .levenshtein: "levenshtein"
        case .jaroWinkler: "jaro_winkler"
        case .ngram: "ngram"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchTermSuggester.SuggestMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing": .missing
            case "popular": .popular
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missing: "missing"
        case .popular: "popular"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchTermSuggester {
    public enum Sort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case score
        case frequency
        case other(String)
    }
}

extension Elastic.Elasticsearch.SearchTermSuggester {
    public enum StringDistance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case damerauLevenshtein
        case levenshtein
        case jaroWinkler
        case ngram
        case other(String)
    }
}

extension Elastic.Elasticsearch.SearchTermSuggester {
    public enum SuggestMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missing
        case popular
        case always
        case other(String)
    }
}
