public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisFingerprintTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisFingerprintTokenFilter.TypeValue
        public var version: String?
        public var maxOutputSize: Int64?
        public var separator: String?

        public init(version: String? = nil, maxOutputSize: Int64? = nil, separator: String? = nil) {
            self.version = version
            self.maxOutputSize = maxOutputSize
            self.separator = separator
            self.type = .fingerprint
        }

        private init(type: Elastic.Elasticsearch.AnalysisFingerprintTokenFilter.TypeValue, version: String?, maxOutputSize: Int64?, separator: String?) {
            self.type = type
            self.version = version
            self.maxOutputSize = maxOutputSize
            self.separator = separator
        }
    }
}

extension Elastic.Elasticsearch.AnalysisFingerprintTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisFingerprintTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fingerprint
    }
}
