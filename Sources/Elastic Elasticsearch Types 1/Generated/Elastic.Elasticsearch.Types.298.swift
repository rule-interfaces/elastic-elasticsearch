public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPatternTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPatternTokenizer.TypeValue
        public var version: String?
        public var flags: String?
        public var group: Int64?
        public var pattern: String?

        public init(version: String? = nil, flags: String? = nil, group: Int64? = nil, pattern: String? = nil) {
            self.version = version
            self.flags = flags
            self.group = group
            self.pattern = pattern
            self.type = .pattern
        }

        private init(type: Elastic.Elasticsearch.AnalysisPatternTokenizer.TypeValue, version: String?, flags: String?, group: Int64?, pattern: String?) {
            self.type = type
            self.version = version
            self.flags = flags
            self.group = group
            self.pattern = pattern
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPatternTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPatternTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pattern
    }
}
