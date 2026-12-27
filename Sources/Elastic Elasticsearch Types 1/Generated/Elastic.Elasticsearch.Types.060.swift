public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlESQLView: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var query: String
        public var description: String?
        public var reserved: Bool?

        public init(name: String, query: String, description: String? = nil, reserved: Bool? = nil) {
            self.name = name
            self.query = query
            self.description = description
            self.reserved = reserved
        }
    }
}
