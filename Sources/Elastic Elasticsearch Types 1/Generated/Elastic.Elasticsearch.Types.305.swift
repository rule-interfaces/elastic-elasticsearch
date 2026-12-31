public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisIcuTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisIcuTokenizer.TypeValue
        public var ruleFiles: String
        public var version: String?

        public init(ruleFiles: String, version: String? = nil) {
            self.ruleFiles = ruleFiles
            self.version = version
            self.type = .icuTokenizer
        }

        private init(type: Elastic.Elasticsearch.AnalysisIcuTokenizer.TypeValue, ruleFiles: String, version: String?) {
            self.type = type
            self.ruleFiles = ruleFiles
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisIcuTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icuTokenizer = "icu_tokenizer"
    }
}
