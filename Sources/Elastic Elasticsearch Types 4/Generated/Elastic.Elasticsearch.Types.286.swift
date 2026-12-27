public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPatternAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisPatternAnalyzer.TypeValue
        public var version: String?
        public var flags: String?
        public var lowercase: Bool?
        public var pattern: String?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?
        public var stopwordsCase: Bool?

        public init(
            version: String? = nil,
            flags: String? = nil,
            lowercase: Bool? = nil,
            pattern: String? = nil,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil,
            stopwordsPath: String? = nil,
            stopwordsCase: Bool? = nil
        ) {
            self.version = version
            self.flags = flags
            self.lowercase = lowercase
            self.pattern = pattern
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
            self.type = .pattern
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisPatternAnalyzer.TypeValue,
            version: String?,
            flags: String?,
            lowercase: Bool?,
            pattern: String?,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords?,
            stopwordsPath: String?,
            stopwordsCase: Bool?
        ) {
            self.type = type
            self.version = version
            self.flags = flags
            self.lowercase = lowercase
            self.pattern = pattern
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
        }
    }
}

extension Elastic.Elasticsearch.AnalysisPatternAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisPatternAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pattern
    }
}
