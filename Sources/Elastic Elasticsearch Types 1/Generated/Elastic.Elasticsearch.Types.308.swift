public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSmartcnTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSmartcnTokenizer.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .smartcnTokenizer
        }

        private init(type: Elastic.Elasticsearch.AnalysisSmartcnTokenizer.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSmartcnTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSmartcnTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartcnTokenizer = "smartcn_tokenizer"
    }
}
