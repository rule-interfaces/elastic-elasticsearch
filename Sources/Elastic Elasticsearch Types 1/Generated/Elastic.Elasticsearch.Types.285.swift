public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisIcuNormalizationTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.TypeValue
        public var name: Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.Name
        public var version: String?

        public init(name: Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.Name, version: String? = nil) {
            self.name = name
            self.version = version
            self.type = .icuNormalizer
        }

        private init(type: Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.TypeValue, name: Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.Name, version: String?) {
            self.type = type
            self.name = name
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nfc": .nfc
            case "nfkc": .nfkc
            case "nfkc_cf": .nfkcCf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nfc: "nfc"
        case .nfkc: "nfkc"
        case .nfkcCf: "nfkc_cf"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icuNormalizer = "icu_normalizer"
    }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationTokenFilter {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nfc
        case nfkc
        case nfkcCf
        case other(String)
    }
}
