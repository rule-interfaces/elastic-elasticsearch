public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSimilarityIb: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.TypeValue
        public var distribution: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Distribution
        public var lambda: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Lambda
        public var normalization: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Normalization

        public init(
            distribution: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Distribution,
            lambda: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Lambda,
            normalization: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Normalization
        ) {
            self.distribution = distribution
            self.lambda = lambda
            self.normalization = normalization
            self.type = .ib
        }

        private init(
            type: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.TypeValue,
            distribution: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Distribution,
            lambda: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Lambda,
            normalization: Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Normalization
        ) {
            self.type = type
            self.distribution = distribution
            self.lambda = lambda
            self.normalization = normalization
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityIb.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Distribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ll": .ll
            case "spl": .spl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ll: "ll"
        case .spl: "spl"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Lambda {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "df": .df
            case "ttf": .ttf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .df: "df"
        case .ttf: "ttf"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityIb.Normalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no": .no
            case "h1": .h1
            case "h2": .h2
            case "h3": .h3
            case "z": .z
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "no"
        case .h1: "h1"
        case .h2: "h2"
        case .h3: "h3"
        case .z: "z"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityIb {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ib = "IB"
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityIb {
    public enum Distribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ll
        case spl
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityIb {
    public enum Lambda: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case df
        case ttf
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityIb {
    public enum Normalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case h1
        case h2
        case h3
        case z
        case other(String)
    }
}
