public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisLowercaseTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.TypeValue
        public var version: String?
        public var language: Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.Language?

        public init(version: String? = nil, language: Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.Language? = nil) {
            self.version = version
            self.language = language
            self.type = .lowercase
        }

        private init(type: Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.TypeValue, version: String?, language: Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.Language?) {
            self.type = type
            self.version = version
            self.language = language
        }
    }
}

extension Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisLowercaseTokenFilter.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "greek": .greek
            case "irish": .irish
            case "turkish": .turkish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .greek: "greek"
        case .irish: "irish"
        case .turkish: "turkish"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisLowercaseTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lowercase
    }
}

extension Elastic.Elasticsearch.AnalysisLowercaseTokenFilter {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greek
        case irish
        case turkish
        case other(String)
    }
}
