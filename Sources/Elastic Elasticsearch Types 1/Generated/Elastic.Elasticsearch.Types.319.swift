public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisNoriAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisNoriAnalyzer.TypeValue
        public var version: String?
        public var decompoundMode: Elastic.Elasticsearch.AnalysisNoriAnalyzer.DecompoundMode?
        public var stoptags: [String]?
        public var userDictionary: String?

        public init(version: String? = nil, decompoundMode: Elastic.Elasticsearch.AnalysisNoriAnalyzer.DecompoundMode? = nil, stoptags: [String]? = nil, userDictionary: String? = nil) {
            self.version = version
            self.decompoundMode = decompoundMode
            self.stoptags = stoptags
            self.userDictionary = userDictionary
            self.type = .nori
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisNoriAnalyzer.TypeValue,
            version: String?,
            decompoundMode: Elastic.Elasticsearch.AnalysisNoriAnalyzer.DecompoundMode?,
            stoptags: [String]?,
            userDictionary: String?
        ) {
            self.type = type
            self.version = version
            self.decompoundMode = decompoundMode
            self.stoptags = stoptags
            self.userDictionary = userDictionary
        }
    }
}

extension Elastic.Elasticsearch.AnalysisNoriAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisNoriAnalyzer.DecompoundMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "discard": .discard
            case "none": .none
            case "mixed": .mixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discard: "discard"
        case .none: "none"
        case .mixed: "mixed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisNoriAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nori
    }
}

extension Elastic.Elasticsearch.AnalysisNoriAnalyzer {
    public enum DecompoundMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discard
        case none
        case mixed
        case other(String)
    }
}
