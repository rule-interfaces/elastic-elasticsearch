public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisJaStopTokenFilter: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.AnalysisJaStopTokenFilter.TypeValue
        public var version: String?
        public var stopwords: Elastic.Elasticsearch.AnalysisStopWords?

        public init(version: String? = nil, stopwords: Elastic.Elasticsearch.AnalysisStopWords? = nil) {
            self.version = version
            self.stopwords = stopwords
            self.type = .jaStop
        }

        private init(type: Elastic.Elasticsearch.AnalysisJaStopTokenFilter.TypeValue, version: String?, stopwords: Elastic.Elasticsearch.AnalysisStopWords?) {
            self.type = type
            self.version = version
            self.stopwords = stopwords
        }
    }
}

extension Elastic.Elasticsearch.AnalysisJaStopTokenFilter.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.AnalysisJaStopTokenFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jaStop = "ja_stop"
    }
}
