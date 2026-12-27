public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScriptLanguagesLanguageContext: Hashable, Sendable, JSON.Coded {
        public var contexts: [String]
        public var language: Elastic.Elasticsearch.ScriptLanguage

        public init(contexts: [String], language: Elastic.Elasticsearch.ScriptLanguage) {
            self.contexts = contexts
            self.language = language
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphExploreControls: Hashable, Sendable, JSON.Coded {
        public var useSignificance: Bool
        public var sampleDiversity: Elastic.Elasticsearch.GraphSampleDiversity?
        public var sampleSize: Int64?
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(useSignificance: Bool, sampleDiversity: Elastic.Elasticsearch.GraphSampleDiversity? = nil, sampleSize: Int64? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.useSignificance = useSignificance
            self.sampleDiversity = sampleDiversity
            self.sampleSize = sampleSize
            self.timeout = timeout
        }
    }
}
