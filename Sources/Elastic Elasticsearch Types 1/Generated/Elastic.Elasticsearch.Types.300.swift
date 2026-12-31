public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSimplePatternSplitTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSimplePatternSplitTokenizer.TypeValue
        public var version: String?
        public var pattern: String?

        public init(version: String? = nil, pattern: String? = nil) {
            self.version = version
            self.pattern = pattern
            self.type = .simplePatternSplit
        }

        private init(type: Elastic.Elasticsearch.AnalysisSimplePatternSplitTokenizer.TypeValue, version: String?, pattern: String?) {
            self.type = type
            self.version = version
            self.pattern = pattern
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSimplePatternSplitTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSimplePatternSplitTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case simplePatternSplit = "simple_pattern_split"
    }
}
