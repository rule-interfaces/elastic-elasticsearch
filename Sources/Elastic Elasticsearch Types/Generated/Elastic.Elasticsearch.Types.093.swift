public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingTextProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingTextProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingTextProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingTextProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var analyzer: String?
        public var boost: Double?
        public var eagerGlobalOrdinals: Bool?
        public var fielddata: Bool?
        public var fielddataFrequencyFilter: Elastic.Elasticsearch.IndicesFielddataFrequencyFilter?
        public var index: Bool?
        public var indexOptions: Elastic.Elasticsearch.MappingTextProperty.IndexOptions?
        public var indexPhrases: Bool?
        public var indexPrefixes: Elastic.Elasticsearch.MappingTextProperty.IndexPrefixes?
        public var norms: Bool?
        public var positionIncrementGap: Int64?
        public var searchAnalyzer: String?
        public var searchQuoteAnalyzer: String?
        public var similarity: Elastic.Elasticsearch.MappingTextProperty.Similarity?
        public var termVector: Elastic.Elasticsearch.MappingTextProperty.TermVector?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingTextProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingTextProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            analyzer: String? = nil,
            boost: Double? = nil,
            eagerGlobalOrdinals: Bool? = nil,
            fielddata: Bool? = nil,
            fielddataFrequencyFilter: Elastic.Elasticsearch.IndicesFielddataFrequencyFilter? = nil,
            index: Bool? = nil,
            indexOptions: Elastic.Elasticsearch.MappingTextProperty.IndexOptions? = nil,
            indexPhrases: Bool? = nil,
            indexPrefixes: Elastic.Elasticsearch.MappingTextProperty.IndexPrefixes? = nil,
            norms: Bool? = nil,
            positionIncrementGap: Int64? = nil,
            searchAnalyzer: String? = nil,
            searchQuoteAnalyzer: String? = nil,
            similarity: Elastic.Elasticsearch.MappingTextProperty.Similarity? = nil,
            termVector: Elastic.Elasticsearch.MappingTextProperty.TermVector? = nil
        ) {
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.copyTo = copyTo
            self.store = store
            self.analyzer = analyzer
            self.boost = boost
            self.eagerGlobalOrdinals = eagerGlobalOrdinals
            self.fielddata = fielddata
            self.fielddataFrequencyFilter = fielddataFrequencyFilter
            self.index = index
            self.indexOptions = indexOptions
            self.indexPhrases = indexPhrases
            self.indexPrefixes = indexPrefixes
            self.norms = norms
            self.positionIncrementGap = positionIncrementGap
            self.searchAnalyzer = searchAnalyzer
            self.searchQuoteAnalyzer = searchQuoteAnalyzer
            self.similarity = similarity
            self.termVector = termVector
            self.type = .text
        }

        private init(
            type: Elastic.Elasticsearch.MappingTextProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingTextProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingTextProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            analyzer: String?,
            boost: Double?,
            eagerGlobalOrdinals: Bool?,
            fielddata: Bool?,
            fielddataFrequencyFilter: Elastic.Elasticsearch.IndicesFielddataFrequencyFilter?,
            index: Bool?,
            indexOptions: Elastic.Elasticsearch.MappingTextProperty.IndexOptions?,
            indexPhrases: Bool?,
            indexPrefixes: Elastic.Elasticsearch.MappingTextProperty.IndexPrefixes?,
            norms: Bool?,
            positionIncrementGap: Int64?,
            searchAnalyzer: String?,
            searchQuoteAnalyzer: String?,
            similarity: Elastic.Elasticsearch.MappingTextProperty.Similarity?,
            termVector: Elastic.Elasticsearch.MappingTextProperty.TermVector?
        ) {
            self.type = type
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.copyTo = copyTo
            self.store = store
            self.analyzer = analyzer
            self.boost = boost
            self.eagerGlobalOrdinals = eagerGlobalOrdinals
            self.fielddata = fielddata
            self.fielddataFrequencyFilter = fielddataFrequencyFilter
            self.index = index
            self.indexOptions = indexOptions
            self.indexPhrases = indexPhrases
            self.indexPrefixes = indexPrefixes
            self.norms = norms
            self.positionIncrementGap = positionIncrementGap
            self.searchAnalyzer = searchAnalyzer
            self.searchQuoteAnalyzer = searchQuoteAnalyzer
            self.similarity = similarity
            self.termVector = termVector
        }
    }
}

extension Elastic.Elasticsearch.MappingTextProperty.Dynamic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "runtime": .runtime
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .runtime: "runtime"
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingTextProperty.SyntheticSourceKeep {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "arrays": .arrays
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .arrays: "arrays"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingTextProperty.IndexOptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "docs": .docs
            case "freqs": .freqs
            case "positions": .positions
            case "offsets": .offsets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .docs: "docs"
        case .freqs: "freqs"
        case .positions: "positions"
        case .offsets: "offsets"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingTextProperty.IndexPrefixes {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .mappingTextIndexPrefixes(try Elastic.Elasticsearch.MappingTextIndexPrefixes.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mappingTextIndexPrefixes(let value): try Elastic.Elasticsearch.MappingTextIndexPrefixes.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.MappingTextProperty.Similarity {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.MappingTextProperty.TermVector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no": .no
            case "yes": .yes
            case "with_offsets": .withOffsets
            case "with_positions": .withPositions
            case "with_positions_offsets": .withPositionsOffsets
            case "with_positions_offsets_payloads": .withPositionsOffsetsPayloads
            case "with_positions_payloads": .withPositionsPayloads
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "no"
        case .yes: "yes"
        case .withOffsets: "with_offsets"
        case .withPositions: "with_positions"
        case .withPositionsOffsets: "with_positions_offsets"
        case .withPositionsOffsetsPayloads: "with_positions_offsets_payloads"
        case .withPositionsPayloads: "with_positions_payloads"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingTextProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingTextProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingTextProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingTextProperty {
    public enum IndexOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case docs
        case freqs
        case positions
        case offsets
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingTextProperty {
    public enum IndexPrefixes: Hashable, Sendable, JSON.Coded {
        indirect case mappingTextIndexPrefixes(Elastic.Elasticsearch.MappingTextIndexPrefixes)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingTextProperty {
    public enum Similarity: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingTextProperty {
    public enum TermVector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case yes
        case withOffsets
        case withPositions
        case withPositionsOffsets
        case withPositionsOffsetsPayloads
        case withPositionsPayloads
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingTextProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
