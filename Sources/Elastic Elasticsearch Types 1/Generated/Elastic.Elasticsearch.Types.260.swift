public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPatternReplaceTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPatternReplaceTokenFilter.TypeValue
        public var pattern: String
        public var version: String?
        public var all: Bool?
        public var flags: String?
        public var replacement: String?

        public init(pattern: String, version: String? = nil, all: Bool? = nil, flags: String? = nil, replacement: String? = nil) {
            self.pattern = pattern
            self.version = version
            self.all = all
            self.flags = flags
            self.replacement = replacement
            self.type = .patternReplace
        }

        private init(type: Elastic.Elasticsearch.AnalysisPatternReplaceTokenFilter.TypeValue, pattern: String, version: String?, all: Bool?, flags: String?, replacement: String?) {
            self.type = type
            self.pattern = pattern
            self.version = version
            self.all = all
            self.flags = flags
            self.replacement = replacement
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPatternReplaceTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPatternReplaceTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case patternReplace = "pattern_replace"
    }
}
