public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisIcuTransformTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.TypeValue
        public var id: String
        public var version: String?
        public var dir: Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.Dir?

        public init(id: String, version: String? = nil, dir: Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.Dir? = nil) {
            self.id = id
            self.version = version
            self.dir = dir
            self.type = .icuTransform
        }

        private init(type: Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.TypeValue, id: String, version: String?, dir: Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.Dir?) {
            self.type = type
            self.id = id
            self.version = version
            self.dir = dir
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter.Dir {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "forward": .forward
            case "reverse": .reverse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .forward: "forward"
        case .reverse: "reverse"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icuTransform = "icu_transform"
    }
}

extension Elastic.Elasticsearch.AnalysisIcuTransformTokenFilter {
    public enum Dir: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case forward
        case reverse
        case other(String)
    }
}
