public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSimilarityDfr: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.TypeValue
        public var afterEffect: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.AfterEffect
        public var basicModel: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.BasicModel
        public var normalization: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.Normalization

        public init(
            afterEffect: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.AfterEffect,
            basicModel: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.BasicModel,
            normalization: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.Normalization
        ) {
            self.afterEffect = afterEffect
            self.basicModel = basicModel
            self.normalization = normalization
            self.type = .dfr
        }

        private init(
            type: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.TypeValue,
            afterEffect: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.AfterEffect,
            basicModel: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.BasicModel,
            normalization: Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.Normalization
        ) {
            self.type = type
            self.afterEffect = afterEffect
            self.basicModel = basicModel
            self.normalization = normalization
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.AfterEffect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no": .no
            case "b": .b
            case "l": .l
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .no: "no"
        case .b: "b"
        case .l: "l"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.BasicModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "be": .be
            case "d": .d
            case "g": .g
            case "if": .`if`
            case "in": .`in`
            case "ine": .ine
            case "p": .p
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .be: "be"
        case .d: "d"
        case .g: "g"
        case .`if`: "if"
        case .`in`: "in"
        case .ine: "ine"
        case .p: "p"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfr.Normalization {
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

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfr {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dfr = "DFR"
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfr {
    public enum AfterEffect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case b
        case l
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfr {
    public enum BasicModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case be
        case d
        case g
        case `if`
        case `in`
        case ine
        case p
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityDfr {
    public enum Normalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case no
        case h1
        case h2
        case h3
        case z
        case other(String)
    }
}
