public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisChineseAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisChineseAnalyzer.TypeValue
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?

        public init(stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil, stopwordsPath: String? = nil) {
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.type = .chinese
        }

        private init(type: Elastic.Elasticsearch.AnalysisChineseAnalyzer.TypeValue, stopwords: Elastic.Elasticsearch.AnalysisStopWords?, stopwordsPath: String?) {
            self.type = type
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
        }
    }
}

extension Elastic.Elasticsearch.AnalysisChineseAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisChineseAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chinese
    }
}
