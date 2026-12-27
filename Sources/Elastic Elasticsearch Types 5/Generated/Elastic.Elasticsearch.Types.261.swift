public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPhraseSuggestCollate: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.SearchPhraseSuggestCollateQuery
        public var params: JSON?
        public var prune: Bool?

        public init(query: Elastic.Elasticsearch.SearchPhraseSuggestCollateQuery, params: JSON? = nil, prune: Bool? = nil) {
            self.query = query
            self.params = params
            self.prune = prune
        }
    }
}
