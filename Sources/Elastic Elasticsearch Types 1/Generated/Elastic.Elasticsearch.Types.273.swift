public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisStemmerOverrideTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisStemmerOverrideTokenFilter.TypeValue
        public var version: String?
        public var rules: [String]?
        public var rulesPath: String?

        public init(version: String? = nil, rules: [String]? = nil, rulesPath: String? = nil) {
            self.version = version
            self.rules = rules
            self.rulesPath = rulesPath
            self.type = .stemmerOverride
        }

        private init(type: Elastic.Elasticsearch.AnalysisStemmerOverrideTokenFilter.TypeValue, version: String?, rules: [String]?, rulesPath: String?) {
            self.type = type
            self.version = version
            self.rules = rules
            self.rulesPath = rulesPath
        }
    }
}

extension Elastic.Elasticsearch.AnalysisStemmerOverrideTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisStemmerOverrideTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stemmerOverride = "stemmer_override"
    }
}
