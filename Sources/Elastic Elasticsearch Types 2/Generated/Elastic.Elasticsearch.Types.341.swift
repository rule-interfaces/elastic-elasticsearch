public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslTermsLookup: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var id: String
        public var path: String
        public var routing: String?

        public init(index: String, id: String, path: String, routing: String? = nil) {
            self.index = index
            self.id = id
            self.path = path
            self.routing = routing
        }
    }
}
