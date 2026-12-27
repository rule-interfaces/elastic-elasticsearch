import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslPercolateQuery: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var boost: Double?
        @Named("_name")
        public var name2: String?
        public var document: JSON?
        public var documents: [JSON]?
        public var id: String?
        public var index: String?
        public var name: String?
        public var preference: String?
        public var routing: String?
        public var version: Int64?

        public init(
            field: String,
            boost: Double? = nil,
            name2: String? = nil,
            document: JSON? = nil,
            documents: [JSON]? = nil,
            id: String? = nil,
            index: String? = nil,
            name: String? = nil,
            preference: String? = nil,
            routing: String? = nil,
            version: Int64? = nil
        ) {
            self.field = field
            self.boost = boost
            self.name2 = name2
            self.document = document
            self.documents = documents
            self.id = id
            self.index = index
            self.name = name
            self.preference = preference
            self.routing = routing
            self.version = version
        }
    }
}
