public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisNGramTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisNGramTokenFilter.TypeValue
        public var version: String?
        public var maxGram: Int64?
        public var minGram: Int64?
        public var preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?

        public init(version: String? = nil, maxGram: Int64? = nil, minGram: Int64? = nil, preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean? = nil) {
            self.version = version
            self.maxGram = maxGram
            self.minGram = minGram
            self.preserveOriginal = preserveOriginal
            self.type = .ngram
        }

        private init(type: Elastic.Elasticsearch.AnalysisNGramTokenFilter.TypeValue, version: String?, maxGram: Int64?, minGram: Int64?, preserveOriginal: Elastic.Elasticsearch.Stringifiedboolean?) {
            self.type = type
            self.version = version
            self.maxGram = maxGram
            self.minGram = minGram
            self.preserveOriginal = preserveOriginal
        }
    }
}

extension Elastic.Elasticsearch.AnalysisNGramTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisNGramTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ngram
    }
}
