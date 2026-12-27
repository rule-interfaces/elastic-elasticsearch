public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisAsciiFoldingTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisAsciiFoldingTokenFilter.TypeValue
        public var version: String?
        public var preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?

        public init(version: String? = nil, preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean? = nil) {
            self.version = version
            self.preserveOriginal = preserveOriginal
            self.type = .asciifolding
        }

        private init(type: Elastic.Elasticsearch.AnalysisAsciiFoldingTokenFilter.TypeValue, version: String?, preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?) {
            self.type = type
            self.version = version
            self.preserveOriginal = preserveOriginal
        }
    }
}

extension Elastic.Elasticsearch.AnalysisAsciiFoldingTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisAsciiFoldingTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asciifolding
    }
}
