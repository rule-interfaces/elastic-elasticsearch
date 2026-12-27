public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisStopTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisStopTokenFilter.TypeValue
        public var version: String?
        public var ignoreCase: Bool?
        public var removeTrailing: Bool?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?

        public init(version: String? = nil, ignoreCase: Bool? = nil, removeTrailing: Bool? = nil, stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil, stopwordsPath: String? = nil) {
            self.version = version
            self.ignoreCase = ignoreCase
            self.removeTrailing = removeTrailing
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.type = .stop
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisStopTokenFilter.TypeValue,
            version: String?,
            ignoreCase: Bool?,
            removeTrailing: Bool?,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords?,
            stopwordsPath: String?
        ) {
            self.type = type
            self.version = version
            self.ignoreCase = ignoreCase
            self.removeTrailing = removeTrailing
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
        }
    }
}

extension Elastic.Elasticsearch.AnalysisStopTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisStopTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stop
    }
}
