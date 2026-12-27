public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSimilarityDfi: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.TypeValue
        public var independenceMeasure: Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.IndependenceMeasure

        public init(independenceMeasure: Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.IndependenceMeasure) {
            self.independenceMeasure = independenceMeasure
            self.type = .dfi
        }

        private init(type: Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.TypeValue, independenceMeasure: Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.IndependenceMeasure) {
            self.type = type
            self.independenceMeasure = independenceMeasure
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfi.IndependenceMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standardized": .standardized
            case "saturated": .saturated
            case "chisquared": .chisquared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardized: "standardized"
        case .saturated: "saturated"
        case .chisquared: "chisquared"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfi {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dfi = "DFI"
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfi {
    public enum IndependenceMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardized
        case saturated
        case chisquared
        case other(String)
    }
}
