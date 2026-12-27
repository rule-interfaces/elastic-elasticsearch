public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSnowballAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSnowballAnalyzer.TypeValue
        public var language: Elastic.Elasticsearch.AnalysisSnowballAnalyzer.Language
        public var version: String?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsCase: Bool?

        public init(language: Elastic.Elasticsearch.AnalysisSnowballAnalyzer.Language, version: String? = nil, stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil, stopwordsCase: Bool? = nil) {
            self.language = language
            self.version = version
            self.stopwords = stopwords
            self.stopwordsCase = stopwordsCase
            self.type = .snowball
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisSnowballAnalyzer.TypeValue,
            language: Elastic.Elasticsearch.AnalysisSnowballAnalyzer.Language,
            version: String?,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords?,
            stopwordsCase: Bool?
        ) {
            self.type = type
            self.language = language
            self.version = version
            self.stopwords = stopwords
            self.stopwordsCase = stopwordsCase
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSnowballAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSnowballAnalyzer.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Arabic": .arabic
            case "Armenian": .armenian
            case "Basque": .basque
            case "Catalan": .catalan
            case "Danish": .danish
            case "Dutch": .dutch
            case "English": .english
            case "Estonian": .estonian
            case "Finnish": .finnish
            case "French": .french
            case "German": .german
            case "German2": .german2
            case "Hungarian": .hungarian
            case "Italian": .italian
            case "Irish": .irish
            case "Kp": .kp
            case "Lithuanian": .lithuanian
            case "Lovins": .lovins
            case "Norwegian": .norwegian
            case "Porter": .porter
            case "Portuguese": .portuguese
            case "Romanian": .romanian
            case "Russian": .russian
            case "Serbian": .serbian
            case "Spanish": .spanish
            case "Swedish": .swedish
            case "Turkish": .turkish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arabic: "Arabic"
        case .armenian: "Armenian"
        case .basque: "Basque"
        case .catalan: "Catalan"
        case .danish: "Danish"
        case .dutch: "Dutch"
        case .english: "English"
        case .estonian: "Estonian"
        case .finnish: "Finnish"
        case .french: "French"
        case .german: "German"
        case .german2: "German2"
        case .hungarian: "Hungarian"
        case .italian: "Italian"
        case .irish: "Irish"
        case .kp: "Kp"
        case .lithuanian: "Lithuanian"
        case .lovins: "Lovins"
        case .norwegian: "Norwegian"
        case .porter: "Porter"
        case .portuguese: "Portuguese"
        case .romanian: "Romanian"
        case .russian: "Russian"
        case .serbian: "Serbian"
        case .spanish: "Spanish"
        case .swedish: "Swedish"
        case .turkish: "Turkish"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSnowballAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snowball
    }
}

extension Elastic.Elasticsearch.AnalysisSnowballAnalyzer {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arabic
        case armenian
        case basque
        case catalan
        case danish
        case dutch
        case english
        case estonian
        case finnish
        case french
        case german
        case german2
        case hungarian
        case italian
        case irish
        case kp
        case lithuanian
        case lovins
        case norwegian
        case porter
        case portuguese
        case romanian
        case russian
        case serbian
        case spanish
        case swedish
        case turkish
        case other(String)
    }
}
