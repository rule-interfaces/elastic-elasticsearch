import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIdsQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var values: Elastic.Elasticsearch.Ids?

        public init(boost: Double? = nil, name: String? = nil, values: Elastic.Elasticsearch.Ids? = nil) {
            self.boost = boost
            self.name = name
            self.values = values
        }
    }
}
