public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisCustomNormalizer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisCustomNormalizer.TypeValue
        public var charFilter: [String]?
        public var filter: [String]?

        public init(charFilter: [String]? = nil, filter: [String]? = nil) {
            self.charFilter = charFilter
            self.filter = filter
            self.type = .custom
        }

        private init(type: Elastic.Elasticsearch.AnalysisCustomNormalizer.TypeValue, charFilter: [String]?, filter: [String]?) {
            self.type = type
            self.charFilter = charFilter
            self.filter = filter
        }
    }
}

extension Elastic.Elasticsearch.AnalysisCustomNormalizer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisCustomNormalizer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
