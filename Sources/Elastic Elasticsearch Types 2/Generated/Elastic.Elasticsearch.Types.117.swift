import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslKqlQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var caseInsensitive: Bool?
        public var defaultField: String?
        public var timeZone: String?

        public init(query: String, boost: Double? = nil, name: String? = nil, caseInsensitive: Bool? = nil, defaultField: String? = nil, timeZone: String? = nil) {
            self.query = query
            self.boost = boost
            self.name = name
            self.caseInsensitive = caseInsensitive
            self.defaultField = defaultField
            self.timeZone = timeZone
        }
    }
}
