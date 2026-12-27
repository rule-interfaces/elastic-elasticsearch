public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingIcuCollationProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingIcuCollationProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingIcuCollationProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingIcuCollationProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var norms: Bool?
        public var indexOptions: Elastic.Elasticsearch.MappingIcuCollationProperty.IndexOptions?
        public var index: Bool?
        public var nullValue: String?
        public var rules: String?
        public var language: String?
        public var country: String?
        public var variant: String?
        public var strength: Elastic.Elasticsearch.MappingIcuCollationProperty.Strength?
        public var decomposition: Elastic.Elasticsearch.MappingIcuCollationProperty.Decomposition?
        public var alternate: Elastic.Elasticsearch.MappingIcuCollationProperty.Alternate?
        public var caseLevel: Bool?
        public var caseFirst: Elastic.Elasticsearch.MappingIcuCollationProperty.CaseFirst?
        public var numeric: Bool?
        public var variableTop: String?
        public var hiraganaQuaternaryMode: Bool?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingIcuCollationProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingIcuCollationProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            norms: Bool? = nil,
            indexOptions: Elastic.Elasticsearch.MappingIcuCollationProperty.IndexOptions? = nil,
            index: Bool? = nil,
            nullValue: String? = nil,
            rules: String? = nil,
            language: String? = nil,
            country: String? = nil,
            variant: String? = nil,
            strength: Elastic.Elasticsearch.MappingIcuCollationProperty.Strength? = nil,
            decomposition: Elastic.Elasticsearch.MappingIcuCollationProperty.Decomposition? = nil,
            alternate: Elastic.Elasticsearch.MappingIcuCollationProperty.Alternate? = nil,
            caseLevel: Bool? = nil,
            caseFirst: Elastic.Elasticsearch.MappingIcuCollationProperty.CaseFirst? = nil,
            numeric: Bool? = nil,
            variableTop: String? = nil,
            hiraganaQuaternaryMode: Bool? = nil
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
            self.norms = norms
            self.indexOptions = indexOptions
            self.index = index
            self.nullValue = nullValue
            self.rules = rules
            self.language = language
            self.country = country
            self.variant = variant
            self.strength = strength
            self.decomposition = decomposition
            self.alternate = alternate
            self.caseLevel = caseLevel
            self.caseFirst = caseFirst
            self.numeric = numeric
            self.variableTop = variableTop
            self.hiraganaQuaternaryMode = hiraganaQuaternaryMode
            self.type = .icuCollationKeyword
        }

        private init(
            type: Elastic.Elasticsearch.MappingIcuCollationProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingIcuCollationProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingIcuCollationProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            norms: Bool?,
            indexOptions: Elastic.Elasticsearch.MappingIcuCollationProperty.IndexOptions?,
            index: Bool?,
            nullValue: String?,
            rules: String?,
            language: String?,
            country: String?,
            variant: String?,
            strength: Elastic.Elasticsearch.MappingIcuCollationProperty.Strength?,
            decomposition: Elastic.Elasticsearch.MappingIcuCollationProperty.Decomposition?,
            alternate: Elastic.Elasticsearch.MappingIcuCollationProperty.Alternate?,
            caseLevel: Bool?,
            caseFirst: Elastic.Elasticsearch.MappingIcuCollationProperty.CaseFirst?,
            numeric: Bool?,
            variableTop: String?,
            hiraganaQuaternaryMode: Bool?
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
            self.norms = norms
            self.indexOptions = indexOptions
            self.index = index
            self.nullValue = nullValue
            self.rules = rules
            self.language = language
            self.country = country
            self.variant = variant
            self.strength = strength
            self.decomposition = decomposition
            self.alternate = alternate
            self.caseLevel = caseLevel
            self.caseFirst = caseFirst
            self.numeric = numeric
            self.variableTop = variableTop
            self.hiraganaQuaternaryMode = hiraganaQuaternaryMode
        }
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingIcuCollationProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingIcuCollationProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty.IndexOptions {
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

extension Elastic.Elasticsearch.MappingIcuCollationProperty.Strength {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "primary": .primary
            case "secondary": .secondary
            case "tertiary": .tertiary
            case "quaternary": .quaternary
            case "identical": .identical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .primary: "primary"
        case .secondary: "secondary"
        case .tertiary: "tertiary"
        case .quaternary: "quaternary"
        case .identical: "identical"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty.Decomposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no": .no
            case "identical": .identical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "no"
        case .identical: "identical"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty.Alternate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "shifted": .shifted
            case "non-ignorable": .nonIgnorable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shifted: "shifted"
        case .nonIgnorable: "non-ignorable"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty.CaseFirst {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lower": .lower
            case "upper": .upper
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lower: "lower"
        case .upper: "upper"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icuCollationKeyword = "icu_collation_keyword"
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty {
    public enum IndexOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case docs
        case freqs
        case positions
        case offsets
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty {
    public enum Strength: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primary
        case secondary
        case tertiary
        case quaternary
        case identical
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty {
    public enum Decomposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case identical
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty {
    public enum Alternate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shifted
        case nonIgnorable
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIcuCollationProperty {
    public enum CaseFirst: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lower
        case upper
        case other(String)
    }
}
