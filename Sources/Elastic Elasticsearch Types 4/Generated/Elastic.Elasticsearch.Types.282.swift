public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisSmartcnStopTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisSmartcnStopTokenFilter.TypeValue
        public var version: String?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?
        public var ignoreCase: Bool?
        public var removeTrailing: Bool?

        public init(version: String? = nil, stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil, stopwordsPath: String? = nil, ignoreCase: Bool? = nil, removeTrailing: Bool? = nil) {
            self.version = version
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.ignoreCase = ignoreCase
            self.removeTrailing = removeTrailing
            self.type = .smartcnStop
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisSmartcnStopTokenFilter.TypeValue,
            version: String?,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords?,
            stopwordsPath: String?,
            ignoreCase: Bool?,
            removeTrailing: Bool?
        ) {
            self.type = type
            self.version = version
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.ignoreCase = ignoreCase
            self.removeTrailing = removeTrailing
        }
    }
}

extension Elastic.Elasticsearch.AnalysisSmartcnStopTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisSmartcnStopTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartcnStop = "smartcn_stop"
    }
}
