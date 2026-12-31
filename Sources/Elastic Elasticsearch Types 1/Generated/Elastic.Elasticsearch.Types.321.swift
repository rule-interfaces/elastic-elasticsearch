public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisIcuAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisIcuAnalyzer.TypeValue
        public var method: Elastic.Elasticsearch.AnalysisIcuAnalyzer.Method
        public var mode: Elastic.Elasticsearch.AnalysisIcuAnalyzer.Mode

        public init(method: Elastic.Elasticsearch.AnalysisIcuAnalyzer.Method, mode: Elastic.Elasticsearch.AnalysisIcuAnalyzer.Mode) {
            self.method = method
            self.mode = mode
            self.type = .icuAnalyzer
        }

        private init(type: Elastic.Elasticsearch.AnalysisIcuAnalyzer.TypeValue, method: Elastic.Elasticsearch.AnalysisIcuAnalyzer.Method, mode: Elastic.Elasticsearch.AnalysisIcuAnalyzer.Mode) {
            self.type = type
            self.method = method
            self.mode = mode
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisIcuAnalyzer.Method {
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

extension Elastic.Elasticsearch.AnalysisIcuAnalyzer.Mode {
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

extension Elastic.Elasticsearch.AnalysisIcuAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icuAnalyzer = "icu_analyzer"
    }
}

extension Elastic.Elasticsearch.AnalysisIcuAnalyzer {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nfc
        case nfkc
        case nfkcCf
        case other(String)
    }
}

extension Elastic.Elasticsearch.AnalysisIcuAnalyzer {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decompose
        case compose
        case other(String)
    }
}
