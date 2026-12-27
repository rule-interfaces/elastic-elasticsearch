public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisFingerprintAnalyzer: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisFingerprintAnalyzer.TypeValue
        public var version: String?
        public var maxOutputSize: Int64?
        public var separator: String?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?
        public var stopwordsPath: String?
        public var stopwordsCase: Bool?

        public init(
            version: String? = nil,
            maxOutputSize: Int64? = nil,
            separator: String? = nil,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil,
            stopwordsPath: String? = nil,
            stopwordsCase: Bool? = nil
        ) {
            self.version = version
            self.maxOutputSize = maxOutputSize
            self.separator = separator
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
            self.type = .fingerprint
        }

        private init(
            type: Elastic.Elasticsearch.AnalysisFingerprintAnalyzer.TypeValue,
            version: String?,
            maxOutputSize: Int64?,
            separator: String?,
            stopwords: Elastic.Elasticsearch.AnalysisStopWords?,
            stopwordsPath: String?,
            stopwordsCase: Bool?
        ) {
            self.type = type
            self.version = version
            self.maxOutputSize = maxOutputSize
            self.separator = separator
            self.stopwords = stopwords
            self.stopwordsPath = stopwordsPath
            self.stopwordsCase = stopwordsCase
        }
    }
}

extension Elastic.Elasticsearch.AnalysisFingerprintAnalyzer.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisFingerprintAnalyzer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fingerprint
    }
}
