public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisStandardAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisStandardAnalyzer.TypeValue
        public var maxTokenLength: Int64?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?
        public var stopwordsCase: Bool?

        public init(maxTokenLength: Int64? = nil, stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil, stopwordsPath: String? = nil, stopwordsCase: Bool? = nil) {
            self.maxTokenLength = maxTokenLength
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
            self.type = .standard
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisStandardAnalyzer.TypeValue,
            maxTokenLength: Int64?,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords?,
            stopwordsPath: String?,
            stopwordsCase: Bool?
        ) {
            self.type = type
            self.maxTokenLength = maxTokenLength
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
        }
    }
}

extension Elastic.Elasticsearch.AnalysisStandardAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisStandardAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}
