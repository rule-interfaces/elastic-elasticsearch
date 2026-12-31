public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisMultiplexerTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisMultiplexerTokenFilter.TypeValue
        public var filters: [String]
        public var version: String?
        public var preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?

        public init(filters: [String], version: String? = nil, preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean? = nil) {
            self.filters = filters
            self.version = version
            self.preserveOriginal = preserveOriginal
            self.type = .multiplexer
        }

        private init(type: Elastic.Elasticsearch.AnalysisMultiplexerTokenFilter.TypeValue, filters: [String], version: String?, preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?) {
            self.type = type
            self.filters = filters
            self.version = version
            self.preserveOriginal = preserveOriginal
        }
    }
}

extension Elastic.Elasticsearch.AnalysisMultiplexerTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisMultiplexerTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiplexer
    }
}
