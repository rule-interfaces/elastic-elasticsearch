public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisFrenchStemTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisFrenchStemTokenFilter.TypeValue
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
            self.type = .frenchStem
        }

        private init(type: Elastic.Elasticsearch.AnalysisFrenchStemTokenFilter.TypeValue, version: String?) {
            self.type = type
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisFrenchStemTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisFrenchStemTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case frenchStem = "french_stem"
    }
}
