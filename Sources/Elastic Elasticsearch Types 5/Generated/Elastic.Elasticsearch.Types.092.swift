import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSpanMultiTermQuery: Hashable, Sendable, JSON.Coded {
        public var match: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(match: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>, boost: Double? = nil, name: String? = nil) {
            self.match = match
            self.boost = boost
            self.name = name
        }
    }
}
