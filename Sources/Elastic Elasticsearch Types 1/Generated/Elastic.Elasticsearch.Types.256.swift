public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisLengthTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisLengthTokenFilter.TypeValue
        public var version: String?
        public var max: Int64?
        public var min: Int64?

        public init(version: String? = nil, max: Int64? = nil, min: Int64? = nil) {
            self.version = version
            self.max = max
            self.min = min
            self.type = .length
        }

        private init(type: Elastic.Elasticsearch.AnalysisLengthTokenFilter.TypeValue, version: String?, max: Int64?, min: Int64?) {
            self.type = type
            self.version = version
            self.max = max
            self.min = min
        }
    }
}

extension Elastic.Elasticsearch.AnalysisLengthTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisLengthTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case length
    }
}
