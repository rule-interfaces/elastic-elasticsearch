import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSpanNotQuery: Hashable, Sendable, JSON.Coded {
        public var exclude: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>
        public var include: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var dist: Int64?
        public var post: Int64?
        public var pre: Int64?

        public init(
            exclude: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>,
            include: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>,
            boost: Double? = nil,
            name: String? = nil,
            dist: Int64? = nil,
            post: Int64? = nil,
            pre: Int64? = nil
        ) {
            self.exclude = exclude
            self.include = include
            self.boost = boost
            self.name = name
            self.dist = dist
            self.post = post
            self.pre = pre
        }
    }
}
