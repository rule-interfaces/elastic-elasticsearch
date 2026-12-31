public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPatternReplaceCharFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPatternReplaceCharFilter.TypeValue
        public var pattern: String
        public var version: String?
        public var flags: String?
        public var replacement: String?

        public init(pattern: String, version: String? = nil, flags: String? = nil, replacement: String? = nil) {
            self.pattern = pattern
            self.version = version
            self.flags = flags
            self.replacement = replacement
            self.type = .patternReplace
        }

        private init(type: Elastic.Elasticsearch.AnalysisPatternReplaceCharFilter.TypeValue, pattern: String, version: String?, flags: String?, replacement: String?) {
            self.type = type
            self.pattern = pattern
            self.version = version
            self.flags = flags
            self.replacement = replacement
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPatternReplaceCharFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPatternReplaceCharFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case patternReplace = "pattern_replace"
    }
}
