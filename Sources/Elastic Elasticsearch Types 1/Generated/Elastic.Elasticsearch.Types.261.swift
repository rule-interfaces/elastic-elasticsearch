public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPersianNormalizationTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPersianNormalizationTokenFilter.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .persianNormalization
        }

        private init(type: Elastic.Elasticsearch.AnalysisPersianNormalizationTokenFilter.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPersianNormalizationTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPersianNormalizationTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case persianNormalization = "persian_normalization"
    }
}
