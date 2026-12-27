import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslSemanticQuery: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(field: String, query: String, boost: Double? = nil, name: String? = nil) {
            self.field = field
            self.query = query
            self.boost = boost
            self.name = name
        }
    }
}
