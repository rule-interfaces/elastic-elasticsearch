import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSpanNearQuery: Hashable, Sendable, JSON.Coded {
        public var clauses: [Elastic.Elasticsearch.QueryDslSpanQuery]
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var inOrder: Bool?
        public var slop: Int64?

        public init(clauses: [Elastic.Elasticsearch.QueryDslSpanQuery], boost: Double? = nil, name: String? = nil, inOrder: Bool? = nil, slop: Int64? = nil) {
            self.clauses = clauses
            self.boost = boost
            self.name = name
            self.inOrder = inOrder
            self.slop = slop
        }
    }
}
