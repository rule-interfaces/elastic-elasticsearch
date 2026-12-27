public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPatternCaptureTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPatternCaptureTokenFilter.TypeValue
        public var patterns: [String]
        public var version: String?
        public var preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?

        public init(patterns: [String], version: String? = nil, preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean? = nil) {
            self.patterns = patterns
            self.version = version
            self.preserveOriginal = preserveOriginal
            self.type = .patternCapture
        }

        private init(type: Elastic.Elasticsearch.AnalysisPatternCaptureTokenFilter.TypeValue, patterns: [String], version: String?, preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?) {
            self.type = type
            self.patterns = patterns
            self.version = version
            self.preserveOriginal = preserveOriginal
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPatternCaptureTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPatternCaptureTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case patternCapture = "pattern_capture"
    }
}
