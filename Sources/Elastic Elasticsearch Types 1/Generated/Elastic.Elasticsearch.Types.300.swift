public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSimplePatternTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSimplePatternTokenizer.TypeValue
        public var version: String?
        public var pattern: String?

        public init(version: String? = nil, pattern: String? = nil) {
            self.version = version
            self.pattern = pattern
            self.type = .simplePattern
        }

        private init(type: Elastic.Elasticsearch.AnalysisSimplePatternTokenizer.TypeValue, version: String?, pattern: String?) {
            self.type = type
            self.version = version
            self.pattern = pattern
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSimplePatternTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSimplePatternTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case simplePattern = "simple_pattern"
    }
}
