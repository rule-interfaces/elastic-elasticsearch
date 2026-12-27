import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSpanWithinQuery: Hashable, Sendable, JSON.Coded {
        public var big: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>
        public var little: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(
            big: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>,
            little: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>,
            boost: Double? = nil,
            name: String? = nil
        ) {
            self.big = big
            self.little = little
            self.boost = boost
            self.name = name
        }
    }
}
