public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchHighlight: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.SearchHighlightFields
        public var type: Elastic.Elasticsearch.SearchHighlighterType?
        public var boundaryChars: String?
        public var boundaryMaxScan: Int64?
        public var boundaryScanner: Elastic.Elasticsearch.SearchHighlight.BoundaryScanner?
        public var boundaryScannerLocale: String?
        public var forceSource: Bool?
        public var fragmenter: Elastic.Elasticsearch.SearchHighlight.Fragmenter?
        public var fragmentSize: Int64?
        public var highlightFilter: Bool?
        public var highlightQuery: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var maxFragmentLength: Int64?
        public var maxAnalyzedOffset: Int64?
        public var noMatchSize: Int64?
        public var numberOfFragments: Int64?
        public var options: [String: JSON]?
        public var order: Elastic.Elasticsearch.SearchHighlight.Order?
        public var phraseLimit: Int64?
        public var postTags: [String]?
        public var preTags: [String]?
        public var requireFieldMatch: Bool?
        public var tagsSchema: String?
        public var encoder: Elastic.Elasticsearch.SearchHighlight.Encoder?

        public init(
            fields: Elastic.Elasticsearch.SearchHighlightFields,
            type: Elastic.Elasticsearch.SearchHighlighterType? = nil,
            boundaryChars: String? = nil,
            boundaryMaxScan: Int64? = nil,
            boundaryScanner: Elastic.Elasticsearch.SearchHighlight.BoundaryScanner? = nil,
            boundaryScannerLocale: String? = nil,
            forceSource: Bool? = nil,
            fragmenter: Elastic.Elasticsearch.SearchHighlight.Fragmenter? = nil,
            fragmentSize: Int64? = nil,
            highlightFilter: Bool? = nil,
            highlightQuery: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            maxFragmentLength: Int64? = nil,
            maxAnalyzedOffset: Int64? = nil,
            noMatchSize: Int64? = nil,
            numberOfFragments: Int64? = nil,
            options: [String: JSON]? = nil,
            order: Elastic.Elasticsearch.SearchHighlight.Order? = nil,
            phraseLimit: Int64? = nil,
            postTags: [String]? = nil,
            preTags: [String]? = nil,
            requireFieldMatch: Bool? = nil,
            tagsSchema: String? = nil,
            encoder: Elastic.Elasticsearch.SearchHighlight.Encoder? = nil
        ) {
            self.fields = fields
            self.type = type
            self.boundaryChars = boundaryChars
            self.boundaryMaxScan = boundaryMaxScan
            self.boundaryScanner = boundaryScanner
            self.boundaryScannerLocale = boundaryScannerLocale
            self.forceSource = forceSource
            self.fragmenter = fragmenter
            self.fragmentSize = fragmentSize
            self.highlightFilter = highlightFilter
            self.highlightQuery = highlightQuery
            self.maxFragmentLength = maxFragmentLength
            self.maxAnalyzedOffset = maxAnalyzedOffset
            self.noMatchSize = noMatchSize
            self.numberOfFragments = numberOfFragments
            self.options = options
            self.order = order
            self.phraseLimit = phraseLimit
            self.postTags = postTags
            self.preTags = preTags
            self.requireFieldMatch = requireFieldMatch
            self.tagsSchema = tagsSchema
            self.encoder = encoder
        }
    }
}

extension Elastic.Elasticsearch.SearchHighlight.BoundaryScanner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chars": .chars
            case "sentence": .sentence
            case "word": .word
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chars: "chars"
        case .sentence: "sentence"
        case .word: "word"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchHighlight.Fragmenter {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "span": .span
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .span: "span"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchHighlight.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "score": .score
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .score: "score"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchHighlight.Encoder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "html": .html
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .html: "html"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SearchHighlight {
    public enum BoundaryScanner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chars
        case sentence
        case word
        case other(String)
    }
}

extension Elastic.Elasticsearch.SearchHighlight {
    public enum Fragmenter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case span
        case other(String)
    }
}

extension Elastic.Elasticsearch.SearchHighlight {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case score
        case other(String)
    }
}

extension Elastic.Elasticsearch.SearchHighlight {
    public enum Encoder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case html
        case other(String)
    }
}
