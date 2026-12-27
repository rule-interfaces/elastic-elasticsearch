public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPhoneticTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.TypeValue
        public var encoder: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Encoder
        public var version: String?
        public var languageset: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset?
        public var maxCodeLen: Int64?
        public var nameType: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.NameType?
        public var replace: Bool?
        public var ruleType: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.RuleType?

        public init(
            encoder: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Encoder,
            version: String? = nil,
            languageset: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset? = nil,
            maxCodeLen: Int64? = nil,
            nameType: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.NameType? = nil,
            replace: Bool? = nil,
            ruleType: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.RuleType? = nil
        ) {
            self.encoder = encoder
            self.version = version
            self.languageset = languageset
            self.maxCodeLen = maxCodeLen
            self.nameType = nameType
            self.replace = replace
            self.ruleType = ruleType
            self.type = .phonetic
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.TypeValue,
            encoder: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Encoder,
            version: String?,
            languageset: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset?,
            maxCodeLen: Int64?,
            nameType: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.NameType?,
            replace: Bool?,
            ruleType: Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.RuleType?
        ) {
            self.type = type
            self.encoder = encoder
            self.version = version
            self.languageset = languageset
            self.maxCodeLen = maxCodeLen
            self.nameType = nameType
            self.replace = replace
            self.ruleType = ruleType
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Encoder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metaphone": .metaphone
            case "double_metaphone": .doubleMetaphone
            case "soundex": .soundex
            case "refined_soundex": .refinedSoundex
            case "caverphone1": .caverphone1
            case "caverphone2": .caverphone2
            case "cologne": .cologne
            case "nysiis": .nysiis
            case "koelnerphonetik": .koelnerphonetik
            case "haasephonetik": .haasephonetik
            case "beider_morse": .beiderMorse
            case "daitch_mokotoff": .daitchMokotoff
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metaphone: "metaphone"
        case .doubleMetaphone: "double_metaphone"
        case .soundex: "soundex"
        case .refinedSoundex: "refined_soundex"
        case .caverphone1: "caverphone1"
        case .caverphone2: "caverphone2"
        case .cologne: "cologne"
        case .nysiis: "nysiis"
        case .koelnerphonetik: "koelnerphonetik"
        case .haasephonetik: "haasephonetik"
        case .beiderMorse: "beider_morse"
        case .daitchMokotoff: "daitch_mokotoff"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "common": .common
            case "cyrillic": .cyrillic
            case "english": .english
            case "french": .french
            case "german": .german
            case "hebrew": .hebrew
            case "hungarian": .hungarian
            case "polish": .polish
            case "romanian": .romanian
            case "russian": .russian
            case "spanish": .spanish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .common: "common"
        case .cyrillic: "cyrillic"
        case .english: "english"
        case .french: "french"
        case .german: "german"
        case .hebrew: "hebrew"
        case .hungarian: "hungarian"
        case .polish: "polish"
        case .romanian: "romanian"
        case .russian: "russian"
        case .spanish: "spanish"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "any": .any
            case "common": .common
            case "cyrillic": .cyrillic
            case "english": .english
            case "french": .french
            case "german": .german
            case "hebrew": .hebrew
            case "hungarian": .hungarian
            case "polish": .polish
            case "romanian": .romanian
            case "russian": .russian
            case "spanish": .spanish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .any: "any"
        case .common: "common"
        case .cyrillic: "cyrillic"
        case .english: "english"
        case .french: "french"
        case .german: "german"
        case .hebrew: "hebrew"
        case .hungarian: "hungarian"
        case .polish: "polish"
        case .romanian: "romanian"
        case .russian: "russian"
        case .spanish: "spanish"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("any"),
                        .string("common"),
                        .string("cyrillic"),
                        .string("english"),
                        .string("french"),
                        .string("german"),
                        .string("hebrew"),
                        .string("hungarian"),
                        .string("polish"),
                        .string("romanian"),
                        .string("russian"),
                        .string("spanish"),
                    ].contains(json)
                {
                    return .choice(try Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset.Choice.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case common
        case cyrillic
        case english
        case french
        case german
        case hebrew
        case hungarian
        case polish
        case romanian
        case russian
        case spanish
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case any
        case common
        case cyrillic
        case english
        case french
        case german
        case hebrew
        case hungarian
        case polish
        case romanian
        case russian
        case spanish
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.NameType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generic": .generic
            case "ashkenazi": .ashkenazi
            case "sephardic": .sephardic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generic: "generic"
        case .ashkenazi: "ashkenazi"
        case .sephardic: "sephardic"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.RuleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approx": .approx
            case "exact": .exact
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approx: "approx"
        case .exact: "exact"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phonetic
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter {
    public enum Encoder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metaphone
        case doubleMetaphone
        case soundex
        case refinedSoundex
        case caverphone1
        case caverphone2
        case cologne
        case nysiis
        case koelnerphonetik
        case haasephonetik
        case beiderMorse
        case daitchMokotoff
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter {
    public enum Languageset: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset.Choice)
        indirect case list([Elastic.Elasticsearch.AnalysisPhoneticTokenFilter.Languageset.List])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter {
    public enum NameType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generic
        case ashkenazi
        case sephardic
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisPhoneticTokenFilter {
    public enum RuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approx
        case exact
        case other(String)
    }
}
