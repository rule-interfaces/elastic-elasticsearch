import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslWrapperQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(query: String, boost: Double? = nil, name: String? = nil) {
            self.query = query
            self.boost = boost
            self.name = name
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslTypeQuery: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(value: String, boost: Double? = nil, name: String? = nil) {
            self.value = value
            self.boost = boost
            self.name = name
        }
    }
}
