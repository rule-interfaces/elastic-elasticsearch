public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisHtmlStripCharFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisHtmlStripCharFilter.TypeValue
        public var version: String?
        public var escapedTags: [String]?

        public init(version: String? = nil, escapedTags: [String]? = nil) {
            self.version = version
            self.escapedTags = escapedTags
            self.type = .htmlStrip
        }

        private init(type: Elastic.Elasticsearch.AnalysisHtmlStripCharFilter.TypeValue, version: String?, escapedTags: [String]?) {
            self.type = type
            self.version = version
            self.escapedTags = escapedTags
        }
    }
}

extension Elastic.Elasticsearch.AnalysisHtmlStripCharFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisHtmlStripCharFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case htmlStrip = "html_strip"
    }
}
