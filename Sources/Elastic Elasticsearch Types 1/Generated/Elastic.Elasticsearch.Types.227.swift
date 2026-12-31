public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisIcuNormalizationCharFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.TypeValue
        public var version: String?
        public var mode: Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.Mode?
        public var name: Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.Name?
        public var unicodeSetFilter: String?

        public init(
            version: String? = nil,
            mode: Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.Mode? = nil,
            name: Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.Name? = nil,
            unicodeSetFilter: String? = nil
        ) {
            self.version = version
            self.mode = mode
            self.name = name
            self.unicodeSetFilter = unicodeSetFilter
            self.type = .icuNormalizer
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.TypeValue,
            version: String?,
            mode: Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.Mode?,
            name: Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.Name?,
            unicodeSetFilter: String?
        ) {
            self.type = type
            self.version = version
            self.mode = mode
            self.name = name
            self.unicodeSetFilter = unicodeSetFilter
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "decompose": .decompose
            case "compose": .compose
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decompose: "decompose"
        case .compose: "compose"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter.Name {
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

extension Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icuNormalizer = "icu_normalizer"
    }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decompose
        case compose
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisIcuNormalizationCharFilter {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nfc
        case nfkc
        case nfkcCf
        case other(String)
    }
}
