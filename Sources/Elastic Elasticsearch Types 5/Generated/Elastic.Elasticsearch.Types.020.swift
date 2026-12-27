public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnrichPolicy: Hashable, Sendable, JSON.Coded {
        public var enrichFields: Elastic.Elasticsearch.Fields
        public var indices: Elastic.Elasticsearch.Indices
        public var matchField: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var name: String?
        public var elasticsearchVersion: String?

        public init(
            enrichFields: Elastic.Elasticsearch.Fields,
            indices: Elastic.Elasticsearch.Indices,
            matchField: String,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            name: String? = nil,
            elasticsearchVersion: String? = nil
        ) {
            self.enrichFields = enrichFields
            self.indices = indices
            self.matchField = matchField
            self.query = query
            self.name = name
            self.elasticsearchVersion = elasticsearchVersion
        }
    }
}
