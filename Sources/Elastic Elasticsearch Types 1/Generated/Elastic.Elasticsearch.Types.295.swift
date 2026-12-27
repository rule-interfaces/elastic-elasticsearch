public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisKeywordTokenizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisKeywordTokenizer.TypeValue
        public var version: String?
        public var bufferSize: Int64?

        public init(version: String? = nil, bufferSize: Int64? = nil) {
            self.version = version
            self.bufferSize = bufferSize
            self.type = .keyword
        }

        private init(type: Elastic.Elasticsearch.AnalysisKeywordTokenizer.TypeValue, version: String?, bufferSize: Int64?) {
            self.type = type
            self.version = version
            self.bufferSize = bufferSize
        }
    }
}

extension Elastic.Elasticsearch.AnalysisKeywordTokenizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisKeywordTokenizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keyword
    }
}
