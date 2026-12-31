public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptsPainlessExecutePainlessContextSetup: Hashable, Sendable, JSON.Coded {
        public var document: JSON
        public var index: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(document: JSON, index: String, query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.document = document
            self.index = index
            self.query = query
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredScript: Hashable, Sendable, JSON.Coded {
        public var lang: Elastic.Elasticsearch.ScriptLanguage
        public var source: Elastic.Elasticsearch.ScriptSource
        public var options: [String: String]?

        public init(lang: Elastic.Elasticsearch.ScriptLanguage, source: Elastic.Elasticsearch.ScriptSource, options: [String: String]? = nil) {
            self.lang = lang
            self.source = source
            self.options = options
        }
    }
}
