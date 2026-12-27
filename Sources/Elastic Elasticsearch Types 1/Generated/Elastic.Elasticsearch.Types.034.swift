public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatPluginsPluginsRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var component: String?
        public var version: String?
        public var description: String?
        public var type: String?

        public init(id: String? = nil, name: String? = nil, component: String? = nil, version: String? = nil, description: String? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.component = component
            self.version = version
            self.description = description
            self.type = type
        }
    }
}
