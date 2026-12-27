public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisIcuFoldingTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisIcuFoldingTokenFilter.TypeValue
        public var unicodeSetFilter: String
        public var version: String?

        public init(unicodeSetFilter: String, version: String? = nil) {
            self.unicodeSetFilter = unicodeSetFilter
            self.version = version
            self.type = .icuFolding
        }

        private init(type: Elastic.Elasticsearch.AnalysisIcuFoldingTokenFilter.TypeValue, unicodeSetFilter: String, version: String?) {
            self.type = type
            self.unicodeSetFilter = unicodeSetFilter
            self.version = version
        }
    }
}

extension Elastic.Elasticsearch.AnalysisIcuFoldingTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisIcuFoldingTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case icuFolding = "icu_folding"
    }
}
