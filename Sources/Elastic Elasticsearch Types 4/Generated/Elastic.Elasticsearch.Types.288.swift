public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisStopAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisStopAnalyzer.TypeValue
        public var version: String?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?
        public var stopwordsCase: Bool?

        public init(version: String? = nil, stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil, stopwordsPath: String? = nil, stopwordsCase: Bool? = nil) {
            self.version = version
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
            self.type = .stop
        }

        private init(type: Elastic.Elasticsearch.AnalysisStopAnalyzer.TypeValue, version: String?, stopwords: Elastic.Elasticsearch.AnalysisStopWords?, stopwordsPath: String?, stopwordsCase: Bool?) {
            self.type = type
            self.version = version
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
        }
    }
}

extension Elastic.Elasticsearch.AnalysisStopAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisStopAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stop
    }
}
