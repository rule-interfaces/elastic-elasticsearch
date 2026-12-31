public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslFieldLookup: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var index: String?
        public var path: String?
        public var routing: String?

        public init(id: String, index: String? = nil, path: String? = nil, routing: String? = nil) {
            self.id = id
            self.index = index
            self.path = path
            self.routing = routing
        }
    }
}
