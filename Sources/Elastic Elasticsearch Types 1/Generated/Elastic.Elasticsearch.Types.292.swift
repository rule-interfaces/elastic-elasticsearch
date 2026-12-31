public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisClassicTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisClassicTokenizer.TypeValue
        public var version: String?
        public var maxTokenLength: Int64?

        public init(version: String? = nil, maxTokenLength: Int64? = nil) {
            self.version = version
            self.maxTokenLength = maxTokenLength
            self.type = .classic
        }

        private init(type: Elastic.Elasticsearch.AnalysisClassicTokenizer.TypeValue, version: String?, maxTokenLength: Int64?) {
            self.type = type
            self.version = version
            self.maxTokenLength = maxTokenLength
        }
    }
}

extension Elastic.Elasticsearch.AnalysisClassicTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisClassicTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case classic
    }
}
