public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisLetterTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisLetterTokenizer.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .letter
        }

        private init(type: Elastic.Elasticsearch.AnalysisLetterTokenizer.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisLetterTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisLetterTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case letter
    }
}
