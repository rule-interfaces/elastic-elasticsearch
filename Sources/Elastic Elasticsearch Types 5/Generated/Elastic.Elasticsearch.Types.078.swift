import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslDisMaxQuery: Hashable, Sendable, JSON.Coded {
        public var queries: [Elastic.Elasticsearch.QueryDslQueryContainer]
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var tieBreaker: Double?

        public init(queries: [Elastic.Elasticsearch.QueryDslQueryContainer], boost: Double? = nil, name: String? = nil, tieBreaker: Double? = nil) {
            self.queries = queries
            self.boost = boost
            self.name = name
            self.tieBreaker = tieBreaker
        }
    }
}
