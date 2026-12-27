import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslHasParentQuery: Hashable, Sendable, JSON.Coded {
        public var parentType: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var ignoreUnmapped: Bool?
        public var innerHits: Elastic.Elasticsearch.SearchInnerHits?
        public var score: Bool?

        public init(
            parentType: String,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            boost: Double? = nil,
            name: String? = nil,
            ignoreUnmapped: Bool? = nil,
            innerHits: Elastic.Elasticsearch.SearchInnerHits? = nil,
            score: Bool? = nil
        ) {
            self.parentType = parentType
            self.query = query
            self.boost = boost
            self.name = name
            self.ignoreUnmapped = ignoreUnmapped
            self.innerHits = innerHits
            self.score = score
        }
    }
}
