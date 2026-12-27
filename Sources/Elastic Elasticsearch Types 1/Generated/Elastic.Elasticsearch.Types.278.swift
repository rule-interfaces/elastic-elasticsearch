public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisTruncateTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisTruncateTokenFilter.TypeValue
        public var version: String?
        public var length: Int64?

        public init(version: String? = nil, length: Int64? = nil) {
            self.version = version
            self.length = length
            self.type = .truncate
        }

        private init(type: Elastic.Elasticsearch.AnalysisTruncateTokenFilter.TypeValue, version: String?, length: Int64?) {
            self.type = type
            self.version = version
            self.length = length
        }
    }
}

extension Elastic.Elasticsearch.AnalysisTruncateTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisTruncateTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case truncate
    }
}
