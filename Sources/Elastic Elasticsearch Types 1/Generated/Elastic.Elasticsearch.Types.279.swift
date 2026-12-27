public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisUniqueTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisUniqueTokenFilter.TypeValue
        public var version: String?
        public var onlyOnSamePosition: Bool?

        public init(version: String? = nil, onlyOnSamePosition: Bool? = nil) {
            self.version = version
            self.onlyOnSamePosition = onlyOnSamePosition
            self.type = .unique
        }

        private init(type: Elastic.Elasticsearch.AnalysisUniqueTokenFilter.TypeValue, version: String?, onlyOnSamePosition: Bool?) {
            self.type = type
            self.version = version
            self.onlyOnSamePosition = onlyOnSamePosition
        }
    }
}

extension Elastic.Elasticsearch.AnalysisUniqueTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisUniqueTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unique
    }
}
