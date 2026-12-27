public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchDirectGenerator: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var maxEdits: Int64?
        public var maxInspections: Double?
        public var maxTermFreq: Double?
        public var minDocFreq: Double?
        public var minWordLength: Int64?
        public var postFilter: String?
        public var preFilter: String?
        public var prefixLength: Int64?
        public var size: Int64?
        public var suggestMode: Elastic.Elasticsearch.SearchDirectGenerator.SuggestMode?

        public init(
            field: String,
            maxEdits: Int64? = nil,
            maxInspections: Double? = nil,
            maxTermFreq: Double? = nil,
            minDocFreq: Double? = nil,
            minWordLength: Int64? = nil,
            postFilter: String? = nil,
            preFilter: String? = nil,
            prefixLength: Int64? = nil,
            size: Int64? = nil,
            suggestMode: Elastic.Elasticsearch.SearchDirectGenerator.SuggestMode? = nil
        ) {
            self.field = field
            self.maxEdits = maxEdits
            self.maxInspections = maxInspections
            self.maxTermFreq = maxTermFreq
            self.minDocFreq = minDocFreq
            self.minWordLength = minWordLength
            self.postFilter = postFilter
            self.preFilter = preFilter
            self.prefixLength = prefixLength
            self.size = size
            self.suggestMode = suggestMode
        }
    }
}

extension Elastic.Elasticsearch.SearchDirectGenerator.SuggestMode {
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

extension Elastic.Elasticsearch.SearchDirectGenerator {
    public enum SuggestMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missing
        case popular
        case always
        case other(String)
    }
}
