import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSpanFirstQuery: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var match: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(end: Int64, match: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslSpanQuery>, boost: Double? = nil, name: String? = nil) {
            self.end = end
            self.match = match
            self.boost = boost
            self.name = name
        }
    }
}
