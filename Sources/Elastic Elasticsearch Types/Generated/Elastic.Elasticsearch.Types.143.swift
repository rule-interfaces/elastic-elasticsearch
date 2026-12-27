public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MsearchTemplateTemplateConfig: Hashable, Sendable, JSON.Coded {
        public var explain: Bool?
        public var id: String?
        public var params: [String: JSON]?
        public var profile: Bool?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(explain: Bool? = nil, id: String? = nil, params: [String: JSON]? = nil, profile: Bool? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.explain = explain
            self.id = id
            self.params = params
            self.profile = profile
            self.source = source
        }
    }
}
