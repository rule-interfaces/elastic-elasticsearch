public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisCzechStemTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisCzechStemTokenFilter.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .czechStem
        }

        private init(type: Elastic.Elasticsearch.AnalysisCzechStemTokenFilter.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisCzechStemTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisCzechStemTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case czechStem = "czech_stem"
    }
}
