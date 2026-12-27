public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSmartcnSentenceTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSmartcnSentenceTokenizer.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .smartcnSentence
        }

        private init(type: Elastic.Elasticsearch.AnalysisSmartcnSentenceTokenizer.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSmartcnSentenceTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSmartcnSentenceTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartcnSentence = "smartcn_sentence"
    }
}
