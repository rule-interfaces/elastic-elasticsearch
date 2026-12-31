public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingDynamicProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingDynamicProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingDynamicProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingDynamicProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var enabled: Bool?
        public var nullValue: Elastic.Elasticsearch.FieldValue?
        public var boost: Double?
        public var coerce: Bool?
        public var script: Elastic.Elasticsearch.Script?
        public var onScriptError: Elastic.Elasticsearch.MappingDynamicProperty.OnScriptError?
        public var ignoreMalformed: Bool?
        public var timeSeriesMetric: Elastic.Elasticsearch.MappingDynamicProperty.TimeSeriesMetric?
        public var timeSeriesDimension: Bool?
        public var analyzer: String?
        public var eagerGlobalOrdinals: Bool?
        public var fielddata: Bool?
        public var fielddataFrequencyFilter: Elastic.Elasticsearch.IndicesFielddataFrequencyFilter?
        public var index: Bool?
        public var indexOptions: Elastic.Elasticsearch.MappingDynamicProperty.IndexOptions?
        public var indexPhrases: Bool?
        public var indexPrefixes: Elastic.Elasticsearch.MappingDynamicProperty.IndexPrefixes?
        public var norms: Bool?
        public var positionIncrementGap: Int64?
        public var searchAnalyzer: String?
        public var searchQuoteAnalyzer: String?
        public var similarity: Elastic.Elasticsearch.MappingDynamicProperty.Similarity?
        public var termVector: Elastic.Elasticsearch.MappingDynamicProperty.TermVector?
        public var format: String?
        public var precisionStep: Int64?
        public var locale: String?
        public var subobjects: Elastic.Elasticsearch.MappingDynamicProperty.Subobjects?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingDynamicProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingDynamicProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            enabled: Bool? = nil,
            nullValue: Elastic.Elasticsearch.FieldValue? = nil,
            boost: Double? = nil,
            coerce: Bool? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            onScriptError: Elastic.Elasticsearch.MappingDynamicProperty.OnScriptError? = nil,
            ignoreMalformed: Bool? = nil,
            timeSeriesMetric: Elastic.Elasticsearch.MappingDynamicProperty.TimeSeriesMetric? = nil,
            timeSeriesDimension: Bool? = nil,
            analyzer: String? = nil,
            eagerGlobalOrdinals: Bool? = nil,
            fielddata: Bool? = nil,
            fielddataFrequencyFilter: Elastic.Elasticsearch.IndicesFielddataFrequencyFilter? = nil,
            index: Bool? = nil,
            indexOptions: Elastic.Elasticsearch.MappingDynamicProperty.IndexOptions? = nil,
            indexPhrases: Bool? = nil,
            indexPrefixes: Elastic.Elasticsearch.MappingDynamicProperty.IndexPrefixes? = nil,
            norms: Bool? = nil,
            positionIncrementGap: Int64? = nil,
            searchAnalyzer: String? = nil,
            searchQuoteAnalyzer: String? = nil,
            similarity: Elastic.Elasticsearch.MappingDynamicProperty.Similarity? = nil,
            termVector: Elastic.Elasticsearch.MappingDynamicProperty.TermVector? = nil,
            format: String? = nil,
            precisionStep: Int64? = nil,
            locale: String? = nil,
            subobjects: Elastic.Elasticsearch.MappingDynamicProperty.Subobjects? = nil
        ) {
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.copyTo = copyTo
            self.store = store
            self.docValues = docValues
            self.enabled = enabled
            self.nullValue = nullValue
            self.boost = boost
            self.coerce = coerce
            self.script = script
            self.onScriptError = onScriptError
            self.ignoreMalformed = ignoreMalformed
            self.timeSeriesMetric = timeSeriesMetric
            self.timeSeriesDimension = timeSeriesDimension
            self.analyzer = analyzer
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
            self.format = format
            self.precisionStep = precisionStep
            self.locale = locale
            self.subobjects = subobjects
            self.type = .dynamicType
        }

        private init(
            type: Elastic.Elasticsearch.MappingDynamicProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingDynamicProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingDynamicProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            enabled: Bool?,
            nullValue: Elastic.Elasticsearch.FieldValue?,
            boost: Double?,
            coerce: Bool?,
            script: Elastic.Elasticsearch.Script?,
            onScriptError: Elastic.Elasticsearch.MappingDynamicProperty.OnScriptError?,
            ignoreMalformed: Bool?,
            timeSeriesMetric: Elastic.Elasticsearch.MappingDynamicProperty.TimeSeriesMetric?,
            timeSeriesDimension: Bool?,
            analyzer: String?,
            eagerGlobalOrdinals: Bool?,
            fielddata: Bool?,
            fielddataFrequencyFilter: Elastic.Elasticsearch.IndicesFielddataFrequencyFilter?,
            index: Bool?,
            indexOptions: Elastic.Elasticsearch.MappingDynamicProperty.IndexOptions?,
            indexPhrases: Bool?,
            indexPrefixes: Elastic.Elasticsearch.MappingDynamicProperty.IndexPrefixes?,
            norms: Bool?,
            positionIncrementGap: Int64?,
            searchAnalyzer: String?,
            searchQuoteAnalyzer: String?,
            similarity: Elastic.Elasticsearch.MappingDynamicProperty.Similarity?,
            termVector: Elastic.Elasticsearch.MappingDynamicProperty.TermVector?,
            format: String?,
            precisionStep: Int64?,
            locale: String?,
            subobjects: Elastic.Elasticsearch.MappingDynamicProperty.Subobjects?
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
            self.docValues = docValues
            self.enabled = enabled
            self.nullValue = nullValue
            self.boost = boost
            self.coerce = coerce
            self.script = script
            self.onScriptError = onScriptError
            self.ignoreMalformed = ignoreMalformed
            self.timeSeriesMetric = timeSeriesMetric
            self.timeSeriesDimension = timeSeriesDimension
            self.analyzer = analyzer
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
            self.format = format
            self.precisionStep = precisionStep
            self.locale = locale
            self.subobjects = subobjects
        }
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingDynamicProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingDynamicProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingDynamicProperty.OnScriptError {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "continue": .`continue`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .`continue`: "continue"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty.TimeSeriesMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gauge": .gauge
            case "counter": .counter
            case "summary": .summary
            case "histogram": .histogram
            case "position": .position
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gauge: "gauge"
        case .counter: "counter"
        case .summary: "summary"
        case .histogram: "histogram"
        case .position: "position"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty.IndexOptions {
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

extension Elastic.Elasticsearch.MappingDynamicProperty.IndexPrefixes {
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

extension Elastic.Elasticsearch.MappingDynamicProperty.Similarity {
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

extension Elastic.Elasticsearch.MappingDynamicProperty.TermVector {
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

extension Elastic.Elasticsearch.MappingDynamicProperty.Subobjects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamicType = "{dynamic_type}"
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum OnScriptError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case `continue`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum TimeSeriesMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gauge
        case counter
        case summary
        case histogram
        case position
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum IndexOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case docs
        case freqs
        case positions
        case offsets
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum IndexPrefixes: Hashable, Sendable, JSON.Coded {
        indirect case mappingTextIndexPrefixes(Elastic.Elasticsearch.MappingTextIndexPrefixes)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum Similarity: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.MappingDynamicProperty {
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

extension Elastic.Elasticsearch.MappingDynamicProperty {
    public enum Subobjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}
