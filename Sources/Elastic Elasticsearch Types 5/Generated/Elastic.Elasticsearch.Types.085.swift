import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslPinnedQuery: Hashable, Sendable, JSON.Coded {
        public var organic: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var ids: [String]?
        public var docs: [Elastic.Elasticsearch.QueryDslPinnedDoc]?

        public init(
            organic: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            boost: Double? = nil,
            name: String? = nil,
            ids: [String]? = nil,
            docs: [Elastic.Elasticsearch.QueryDslPinnedDoc]? = nil
        ) {
            self.organic = organic
            self.boost = boost
            self.name = name
            self.ids = ids
            self.docs = docs
        }
    }
}
