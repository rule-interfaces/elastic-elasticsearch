public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisMappingCharFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisMappingCharFilter.TypeValue
        public var version: String?
        public var mappings: [String]?
        public var mappingsPath: String?

        public init(version: String? = nil, mappings: [String]? = nil, mappingsPath: String? = nil) {
            self.version = version
            self.mappings = mappings
            self.mappingsPath = mappingsPath
            self.type = .mapping
        }

        private init(type: Elastic.Elasticsearch.AnalysisMappingCharFilter.TypeValue, version: String?, mappings: [String]?, mappingsPath: String?) {
            self.type = type
            self.version = version
            self.mappings = mappings
            self.mappingsPath = mappingsPath
        }
    }
}

extension Elastic.Elasticsearch.AnalysisMappingCharFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisMappingCharFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mapping
    }
}
