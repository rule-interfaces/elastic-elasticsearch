public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSerbianNormalizationTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSerbianNormalizationTokenFilter.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .serbianNormalization
        }

        private init(type: Elastic.Elasticsearch.AnalysisSerbianNormalizationTokenFilter.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSerbianNormalizationTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSerbianNormalizationTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serbianNormalization = "serbian_normalization"
    }
}
