public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisRussianAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisRussianAnalyzer.TypeValue
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?
        public var stopwordsCase: Bool?
        public var stemExclusion: [String]?

        public init(stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil, stopwordsPath: String? = nil, stopwordsCase: Bool? = nil, stemExclusion: [String]? = nil) {
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
            self.stemExclusion = stemExclusion
            self.type = .russian
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisRussianAnalyzer.TypeValue,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords?,
            stopwordsPath: String?,
            stopwordsCase: Bool?,
            stemExclusion: [String]?
        ) {
            self.type = type
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
            self.stemExclusion = stemExclusion
        }
    }
}

extension Elastic.Elasticsearch.AnalysisRussianAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisRussianAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case russian
    }
}
