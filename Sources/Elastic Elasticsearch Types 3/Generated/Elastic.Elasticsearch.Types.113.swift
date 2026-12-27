public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRulesQueryRuleActions: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?
        public var docs: [Elastic.Elasticsearch.QueryDslPinnedDoc]?

        public init(ids: [String]? = nil, docs: [Elastic.Elasticsearch.QueryDslPinnedDoc]? = nil) {
            self.ids = ids
            self.docs = docs
        }
    }
}
