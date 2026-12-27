public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPhraseSuggestCollateQuery: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var source: Elastic.Elasticsearch.ScriptSource?

        public init(id: String? = nil, source: Elastic.Elasticsearch.ScriptSource? = nil) {
            self.id = id
            self.source = source
        }
    }
}
