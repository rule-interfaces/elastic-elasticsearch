public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NestedSortValue: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var maxChildren: Int64?
        public var nested: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.NestedSortValue>?

        public init(
            path: String,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            maxChildren: Int64? = nil,
            nested: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.NestedSortValue>? = nil
        ) {
            self.path = path
            self.filter = filter
            self.maxChildren = maxChildren
            self.nested = nested
        }
    }
}
