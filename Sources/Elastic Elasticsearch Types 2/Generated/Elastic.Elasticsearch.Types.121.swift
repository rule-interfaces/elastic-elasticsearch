import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslParentIdQuery: Hashable, Sendable, JSON.Coded {
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var id: String?
        public var ignoreUnmapped: Bool?
        public var type: String?

        public init(boost: Double? = nil, name: String? = nil, id: String? = nil, ignoreUnmapped: Bool? = nil, type: String? = nil) {
            self.boost = boost
            self.name = name
            self.id = id
            self.ignoreUnmapped = ignoreUnmapped
            self.type = type
        }
    }
}
