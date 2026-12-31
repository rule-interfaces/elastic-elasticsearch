import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisIcuCollationTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.TypeValue
        public var version: String?
        public var alternate: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Alternate?
        @Named("caseFirst")
        public var caseFirst: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.CaseFirst?
        @Named("caseLevel")
        public var caseLevel: Bool?
        public var country: String?
        public var decomposition: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Decomposition?
        @Named("hiraganaQuaternaryMode")
        public var hiraganaQuaternaryMode: Bool?
        public var language: String?
        public var numeric: Bool?
        public var rules: String?
        public var strength: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Strength?
        @Named("variableTop")
        public var variableTop: String?
        public var variant: String?

        public init(
            version: String? = nil,
            alternate: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Alternate? = nil,
            caseFirst: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.CaseFirst? = nil,
            caseLevel: Bool? = nil,
            country: String? = nil,
            decomposition: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Decomposition? = nil,
            hiraganaQuaternaryMode: Bool? = nil,
            language: String? = nil,
            numeric: Bool? = nil,
            rules: String? = nil,
            strength: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Strength? = nil,
            variableTop: String? = nil,
            variant: String? = nil
        ) {
            self.version = version
            self.alternate = alternate
            self.caseFirst = caseFirst
            self.caseLevel = caseLevel
            self.country = country
            self.decomposition = decomposition
            self.hiraganaQuaternaryMode = hiraganaQuaternaryMode
            self.language = language
            self.numeric = numeric
            self.rules = rules
            self.strength = strength
            self.variableTop = variableTop
            self.variant = variant
            self.type = .icuCollation
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.TypeValue,
            version: String?,
            alternate: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Alternate?,
            caseFirst: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.CaseFirst?,
            caseLevel: Bool?,
            country: String?,
            decomposition: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Decomposition?,
            hiraganaQuaternaryMode: Bool?,
            language: String?,
            numeric: Bool?,
            rules: String?,
            strength: Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Strength?,
            variableTop: String?,
            variant: String?
        ) {
            self.type = type
            self.version = version
            self.alternate = alternate
            self.caseFirst = caseFirst
            self.caseLevel = caseLevel
            self.country = country
            self.decomposition = decomposition
            self.hiraganaQuaternaryMode = hiraganaQuaternaryMode
            self.language = language
            self.numeric = numeric
            self.rules = rules
            self.strength = strength
            self.variableTop = variableTop
            self.variant = variant
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Alternate {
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

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.CaseFirst {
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

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Decomposition {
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

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter.Strength {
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

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icuCollation = "icu_collation"
    }
}

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter {
    public enum Alternate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shifted
        case nonIgnorable
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter {
    public enum CaseFirst: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lower
        case upper
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter {
    public enum Decomposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case identical
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisIcuCollationTokenFilter {
    public enum Strength: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primary
        case secondary
        case tertiary
        case quaternary
        case identical
        case other(String)
    }
}
