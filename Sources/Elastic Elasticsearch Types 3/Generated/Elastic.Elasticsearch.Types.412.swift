public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSearchTemplateRequestBody: Hashable, Sendable, JSON.Coded {
        public var explain: Bool?
        public var id: String?
        public var lang: Elastic.Elasticsearch.ScriptLanguage?
        public var params: [String: JSON]?
        public var profile: Bool?
        public var source: String?

        public init(explain: Bool? = nil, id: String? = nil, lang: Elastic.Elasticsearch.ScriptLanguage? = nil, params: [String: JSON]? = nil, profile: Bool? = nil, source: String? = nil) {
            self.explain = explain
            self.id = id
            self.lang = lang
            self.params = params
            self.profile = profile
            self.source = source
        }
    }
}
