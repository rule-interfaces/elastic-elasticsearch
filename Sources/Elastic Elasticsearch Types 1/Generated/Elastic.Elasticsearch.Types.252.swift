public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKeepTypesTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.TypeValue
        public var types: [String]
        public var version: String?
        public var mode: Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.Mode?

        public init(types: [String], version: String? = nil, mode: Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.Mode? = nil) {
            self.types = types
            self.version = version
            self.mode = mode
            self.type = .keepTypes
        }

        private init(type: Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.TypeValue, types: [String], version: String?, mode: Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.Mode?) {
            self.type = type
            self.types = types
            self.version = version
            self.mode = mode
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "include": .include
            case "exclude": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "include"
        case .exclude: "exclude"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keepTypes = "keep_types"
    }
}

extension Elastic.Elasticsearch.AnalysisKeepTypesTokenFilter {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}
