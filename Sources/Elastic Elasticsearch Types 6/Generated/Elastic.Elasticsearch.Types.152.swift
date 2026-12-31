public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherScriptCondition: Hashable, Sendable, JSON.Coded {
        public var lang: Elastic.Elasticsearch.ScriptLanguage?
        public var params: [String: JSON]?
        public var source: Elastic.Elasticsearch.ScriptSource?
        public var id: String?

        public init(lang: Elastic.Elasticsearch.ScriptLanguage? = nil, params: [String: JSON]? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil, id: String? = nil) {
            self.lang = lang
            self.params = params
            self.source = source
            self.id = id
        }
    }
}
