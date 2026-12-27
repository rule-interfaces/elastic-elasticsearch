public import JSON

extension Elastic.Elasticsearch {
    public enum AnalysisStopWordLanguage: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.AnalysisStopWordLanguage.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AnalysisStopWordLanguage.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "_arabic_": .arabic
            case "_armenian_": .armenian
            case "_basque_": .basque
            case "_bengali_": .bengali
            case "_brazilian_": .brazilian
            case "_bulgarian_": .bulgarian
            case "_catalan_": .catalan
            case "_czech_": .czech
            case "_danish_": .danish
            case "_dutch_": .dutch
            case "_english_": .english
            case "_estonian_": .estonian
            case "_finnish_": .finnish
            case "_french_": .french
            case "_galician_": .galician
            case "_german_": .german
            case "_greek_": .greek
            case "_hindi_": .hindi
            case "_hungarian_": .hungarian
            case "_indonesian_": .indonesian
            case "_irish_": .irish
            case "_italian_": .italian
            case "_latvian_": .latvian
            case "_lithuanian_": .lithuanian
            case "_norwegian_": .norwegian
            case "_persian_": .persian
            case "_portuguese_": .portuguese
            case "_romanian_": .romanian
            case "_russian_": .russian
            case "_serbian_": .serbian
            case "_sorani_": .sorani
            case "_spanish_": .spanish
            case "_swedish_": .swedish
            case "_thai_": .thai
            case "_turkish_": .turkish
            case "_none_": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arabic: "_arabic_"
        case .armenian: "_armenian_"
        case .basque: "_basque_"
        case .bengali: "_bengali_"
        case .brazilian: "_brazilian_"
        case .bulgarian: "_bulgarian_"
        case .catalan: "_catalan_"
        case .czech: "_czech_"
        case .danish: "_danish_"
        case .dutch: "_dutch_"
        case .english: "_english_"
        case .estonian: "_estonian_"
        case .finnish: "_finnish_"
        case .french: "_french_"
        case .galician: "_galician_"
        case .german: "_german_"
        case .greek: "_greek_"
        case .hindi: "_hindi_"
        case .hungarian: "_hungarian_"
        case .indonesian: "_indonesian_"
        case .irish: "_irish_"
        case .italian: "_italian_"
        case .latvian: "_latvian_"
        case .lithuanian: "_lithuanian_"
        case .norwegian: "_norwegian_"
        case .persian: "_persian_"
        case .portuguese: "_portuguese_"
        case .romanian: "_romanian_"
        case .russian: "_russian_"
        case .serbian: "_serbian_"
        case .sorani: "_sorani_"
        case .spanish: "_spanish_"
        case .swedish: "_swedish_"
        case .thai: "_thai_"
        case .turkish: "_turkish_"
        case .none: "_none_"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisStopWordLanguage {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("_arabic_"),
                        .string("_armenian_"),
                        .string("_basque_"),
                        .string("_bengali_"),
                        .string("_brazilian_"),
                        .string("_bulgarian_"),
                        .string("_catalan_"),
                        .string("_czech_"),
                        .string("_danish_"),
                        .string("_dutch_"),
                        .string("_english_"),
                        .string("_estonian_"),
                        .string("_finnish_"),
                        .string("_french_"),
                        .string("_galician_"),
                        .string("_german_"),
                        .string("_greek_"),
                        .string("_hindi_"),
                        .string("_hungarian_"),
                        .string("_indonesian_"),
                        .string("_irish_"),
                        .string("_italian_"),
                        .string("_latvian_"),
                        .string("_lithuanian_"),
                        .string("_norwegian_"),
                        .string("_persian_"),
                        .string("_portuguese_"),
                        .string("_romanian_"),
                        .string("_russian_"),
                        .string("_serbian_"),
                        .string("_sorani_"),
                        .string("_spanish_"),
                        .string("_swedish_"),
                        .string("_thai_"),
                        .string("_turkish_"),
                        .string("_none_"),
                    ].contains(json)
                {
                    return .choice(try Elastic.Elasticsearch.AnalysisStopWordLanguage.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.AnalysisStopWordLanguage.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AnalysisStopWordLanguage {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arabic
        case armenian
        case basque
        case bengali
        case brazilian
        case bulgarian
        case catalan
        case czech
        case danish
        case dutch
        case english
        case estonian
        case finnish
        case french
        case galician
        case german
        case greek
        case hindi
        case hungarian
        case indonesian
        case irish
        case italian
        case latvian
        case lithuanian
        case norwegian
        case persian
        case portuguese
        case romanian
        case russian
        case serbian
        case sorani
        case spanish
        case swedish
        case thai
        case turkish
        case none
        case other(String)
    }
}
