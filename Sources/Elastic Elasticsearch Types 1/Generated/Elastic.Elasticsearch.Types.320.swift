public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisWhitespaceAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisWhitespaceAnalyzer.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .whitespace
        }

        private init(type: Elastic.Elasticsearch.AnalysisWhitespaceAnalyzer.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisWhitespaceAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisWhitespaceAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case whitespace
    }
}
